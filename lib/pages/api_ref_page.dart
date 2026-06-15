import 'package:flutter/material.dart';

class ApiRefPage extends StatelessWidget {
  const ApiRefPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API 参考')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section(context, '事件回调', [
            _api('onGroupMsg(event)', '群消息事件。event 包含 room_id, uid, msg_id, content, nickname, msg_type, reply_to, image_urls, timestamp'),
            _api('onPrivateMsg(event)', '私聊消息事件。event 包含 from_uid, msg_id, content, msg_type, reply_to, image_urls, timestamp'),
            _api('onGroupJoin(event)', '入群事件。event 包含 room_id, uid'),
            _api('onGroupLeave(event)', '退群/踢出事件。event 包含 room_id, uid'),
            _api('onGroupMute(event)', '禁言/解禁事件。event 包含 room_id, uid, duration'),
            _api('onGroupDisband(event)', '群解散事件。event 包含 room_id'),
          ]),
          _section(context, '事件上下文方法', [
            _api('getMsgId()', '获取当前消息ID'),
            _api('getMsgSender()', '获取消息发送者UID（自动适配群聊/私聊）'),
            _api('getMsgContent()', '获取消息内容'),
            _api('getMsgType()', '获取消息类型'),
            _api('getMsgImageUrls()', '获取图片URL'),
            _api('getMsgReplyTo()', '获取回复的消息ID'),
            _api('getMsgTimestamp()', '获取消息时间戳'),
            _api('getBotId()', '获取Bot ID'),
            _api('getBotUid()', '获取Bot UID'),
          ]),
          _section(context, '群聊方法', [
            _api('sendGroupMsg(roomID, content)', '发送群消息，返回 {success, msg_id}'),
            _api('replyGroupMsg(event, content)', '回复群消息。也支持 replyGroupMsg(gid, oriMsgId, content)'),
            _api('recallGroupMsg(roomID, msgID)', '撤回群消息'),
            _api('setGroupEssence(roomID, msgID)', '设置群精华消息'),
            _api('unsetGroupEssence(roomID, msgID)', '取消群精华消息'),
            _api('muteGroupMember(roomID, uid, seconds)', '禁言群成员'),
            _api('unmuteGroupMember(roomID, uid)', '解除禁言'),
            _api('sendGroupImage(roomID, url)', '发送群图片，需HTTP权限'),
            _api('leaveGroup(roomID)', '退出群聊'),
          ]),
          _section(context, '私聊方法', [
            _api('sendPrivateMsg(uid, content)', '发送私聊消息'),
            _api('replyPrivateMsg(event, content)', '回复私聊消息。也支持 replyPrivateMsg(uid, oriMsgId, content)'),
            _api('recallPrivateMsg(uid, msgID)', '撤回私聊消息'),
            _api('sendPvtImage(uid, url)', '发送私聊图片，需HTTP权限'),
          ]),
          _section(context, '通知方法', [
            _api('sendNotice(uid, title, content)', '发送通知，需通知权限'),
          ]),
          _section(context, '信息查询', [
            _api('getUserInfo(uid)', '获取用户信息 {uid, nickname, avatar, ...}'),
            _api('getGroupInfo(roomID)', '获取群信息 {room_id, name, owner_uid, ...}'),
            _api('getGroupMemberCount(roomID)', '获取群成员数量'),
            _api('isGroupMember(roomID, uid)', '判断是否为群成员，返回 bool'),
            _api('getGroupAdminPermissions(roomID)', '获取群管理员权限'),
            _api('inGroup(roomID)', '判断Bot是否在群内，返回 bool'),
          ]),
          _section(context, '外部服务', [
            _api('httpGet(url)', 'HTTP GET请求，需HTTP权限'),
            _api('httpPost(url, body, contentType?)', 'HTTP POST请求，需HTTP权限'),
          ]),
          _section(context, '定时任务', [
            _api('cron(expression, handlerName)', '注册定时任务。表达式5字段: "分 时 日 月 周"\n例: cron("*/5 * * * *", "check") 表示每5分钟执行'),
          ]),
          _section(context, '通用方法', [
            _api('contains(str, sub)', '字符串包含判断'),
            _api('startsWith(str, prefix)', '前缀判断'),
            _api('endsWith(str, suffix)', '后缀判断'),
            _api('len(val)', '获取长度（字符串/数组/Map）'),
            _api('toString(val)', '转为字符串'),
            _api('toNumber(val)', '转为数字'),
            _api('now()', '当前Unix时间戳'),
            _api('split(str, sep)', '字符串分割，返回数组'),
            _api('replace(str, old, new)', '字符串替换'),
            _api('trim(str)', '去除首尾空白'),
            _api('substring(str, start, end)', '截取子字符串'),
            _api('indexOf(str, sub)', '查找子串位置，未找到返回-1'),
            _api('matchKeyword(content, keywords)', '多关键词匹配。keywords支持数组["a","b"]或逗号分隔"a,b"，返回匹配到的第一个关键词，未匹配返回空字符串'),
            _api('matchRegex(content, pattern)', '正则表达式匹配，返回true/false'),
            _api('push(arr, item)', '数组追加元素'),
            _api('size(val)', '获取大小（array/map/string）'),
          ]),
          _section(context, '调试方法', [
            _api('log(msg)', '输出日志'),
            _api('err(msg)', '输出错误日志'),
          ]),
          _section(context, '语法特性', [
            _api('变量赋值', 'x = 10  name = "hello"'),
            _api('条件语句', 'if (cond) { } else if (cond2) { } else { }'),
            _api('for循环', 'for (init; cond; step) { }'),
            _api('while循环', 'while (cond) { }'),
            _api('循环控制', 'break  /  continue'),
            _api('数组', 'arr = [1, 2, 3]  arr[0]  push(arr, 4)'),
            _api('算术运算', '+  -  *  /  %  (+也支持字符串拼接)'),
            _api('比较运算', '==  !=  <  >  <=  >='),
            _api('逻辑运算', '&&  ||  !  (短路求值)'),
            _api('返回', 'return value'),
          ]),
          _section(context, '异常类型', [
            _api('ArgErr', '参数错误（参数不足、类型不匹配等）'),
            _api('HnPmsDenied', '权限不足（缺少管理员权限、HTTP权限等）'),
            _api('InvalidMsg', '消息无效（消息不存在、用户不存在等）'),
            _api('NtcNAuth', '通知权限未授权（sendNotice时can_notify!=1）'),
          ]),
          _section(context, '执行限制', [
            _api('步数上限', '单次事件回调最大执行100000步，防止死循环'),
          ]),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _api(String name, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 220),
            child: Text(name, style: const TextStyle(fontFamily: 'monospace', fontSize: 12, fontWeight: FontWeight.w500)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(desc, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}
