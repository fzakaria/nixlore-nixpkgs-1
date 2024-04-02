From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pingme: init at 0.2.6
Date: Tue, 02 Apr 2024 11:05:13 +0000
Message-ID: <300838.r1973414121@nixpkgs.nixlore.dev>
In-Reply-To: <300838@nixpkgs.nixlore.dev>
References: <300838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300838#pullrequestreview-1973414121
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
=> nix shell github:emilytrau/nixpkgs/pingme#pingme
=> pingme --help
NAME:
   PingMe - Send message to multiple platforms

USAGE:
   pingme [global options] command [command options] [arguments...]

VERSION:
   0.2.6

DESCRIPTION:
   PingMe is a CLI tool which provides the ability to send messages or alerts to multiple 
   messaging platforms and also email, everything is configurable via environment
   variables and command line switches.Currently supported platforms include Slack, Telegram,
   RocketChat, Discord, Pushover, Mattermost, Pushbullet, Microsoft Teams, Twillio, Mastodon,
   email address, Line, Gotify and Wechat.

COMMANDS:
   telegram    Send message to telegram
   rocketchat  Send message to rocketchat
   slack       Send message to slack
   discord     Send message to discord
   teams       Send message to microsoft teams
   pushover    Send message to pushover
   email       Send an email
   mattermost  Send message to mattermost
   pushbullet  Send message to pushbullet
   twillio     Send sms via twillio
   zulip       Send message to zulip
   mastodon    Set status message for mastodon
   line        Send message to line messenger
   wechat      Send message to wechat official account
   gotify      Send push notification to gotify server
   textmagic   Send message via TextMagic
   matrix      Send message via matrix
   help, h     Shows a list of commands or help for one command

GLOBAL OPTIONS:
   --help, -h     show help (default: false)
   --version, -v  print the version (default: false)
   

=> pingme telegram --help
NAME:
   pingme telegram - Send message to telegram

USAGE:
   pingme telegram --token '123' --channel '-123456' --msg 'some message'

DESCRIPTION:
   Telegram uses bot token to authenticate & send messages to defined channels.
   Multiple channel ids can be used separated by comma ','.
   All configuration options are also available via environment variables.

OPTIONS:
   --channel value, -c value  Channel ids of telegram. [$TELEGRAM_CHANNELS]
   --msg value, -m value      Message content. [$TELEGRAM_MESSAGE]
   --title value              Title of the message. (default: "⏰ Tue Apr  2 19:04:43 CST 2024") [$TELEGRAM_TITLE]
   --token value, -t value    Token of telegram bot used for sending message. [$TELEGRAM_TOKEN]
```

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>
