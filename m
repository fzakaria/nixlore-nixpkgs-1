From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add commandLineArgs
Date: Tue, 08 Jul 2025 19:49:28 +0000
Message-ID: <422964.c3050124201@nixpkgs.nixlore.dev>
In-Reply-To: <422964@nixpkgs.nixlore.dev>
References: <422964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422964#issuecomment-3050124201
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `--add-flags "--enable-blink-features=MiddleClickAutoscroll"`

```
cat /nix/store/fgkz3yw96igdprnz7pyqyd1ci0cqqfw2-discord-0.0.350/bin/Discord
#! /nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash -e
/nix/store/c777ck8hy270x4b11wj71vmrq5lz92qy-disable-breaking-updates.py/bin/disable-breaking-updates.py
exec "/nix/store/fgkz3yw96igdprnz7pyqyd1ci0cqqfw2-discord-0.0.350/Applications/Discord.app/Contents/MacOS/Discord"  --add-flags "--enable-blink-features=MiddleClickAutoscroll" "$@"
```

Also, ran Discord and test it out and It worked as expected
