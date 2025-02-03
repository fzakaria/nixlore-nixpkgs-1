From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Mon, 03 Feb 2025 11:10:53 +0000
Message-ID: <377827.c2630642766@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-2630642766
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think just a policy of doing these changes alongside the relevant nixpkgs package/module maintainers should be enough. People get some time to trial the changes before merging & then know to be on the look out for issues or PRs with fixes in the coming weeks.

And probably pausing this initiative before ZHF.

Also I'd say any additional hardening should probably be shared upstream so some if it could be included across more distros/releases and also gives an opportunity to get upstream maintainer input on potential issues before merging the change.
