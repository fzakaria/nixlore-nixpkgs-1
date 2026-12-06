From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Sun, 06 Dec 2026 02:05:46 +0000
Message-ID: <595331.c7449678982@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7449678982
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206020546.SQTAy0HoQf07ZEGgIQWVblRmiVZriqLNdJ8oRbh-jZY@z>

> > , still need help for darwin, regarding the codesign or whatever thing for the widget sandbox
> 
> Can you provide the error?

https://github.com/telegramdesktop/tdesktop/blob/b6595496ca487b5ab480243de8b7589d26d3769e/Telegram/cmake/widget_helper_identity.py#L59

this part, the `codesign` binary provided by nixpkgs's `darwin.sigtool` does not implement the `--display` flag.
