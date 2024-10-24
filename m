From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] send: init at 3.4.23
Date: Thu, 24 Oct 2024 15:26:24 +0000
Message-ID: <350931.c2435605408@nixpkgs.nixlore.dev>
In-Reply-To: <350931@nixpkgs.nixlore.dev>
References: <350931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350931#issuecomment-2435605408
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I understand "mainstream" correctly.

Mozilla originally developed send. The link is [here](https://github.com/mozilla/send), and it is marked as archive. Timvisee/send is a fork version maintained by the community.

> A fork of Mozilla's [Firefox Send](https://github.com/mozilla/send). Mozilla discontinued Send, this fork is a community effort to keep the project up-to-date and alive.
> Forked [at](https://gitlab.com/timvisee/send/-/commit/3e9be676413a6e1baaf6a354c180e91899d10bec) Mozilla's last publicly hosted version
Mozilla & Firefox branding [is](https://gitlab.com/timvisee/send/-/merge_requests/2) removed so you can legally self-host
Kept compatible with [ffsend](https://github.com/timvisee/ffsend) (CLI for Send)
Dependencies have been updated
Mozilla's [changes](https://gitlab.com/timvisee/send/-/compare/3e9be676413a6e1baaf6a354c180e91899d10bec...mozilla-master) since the fork have been selectively [merged](https://gitlab.com/timvisee/send/-/merge_requests/3)
Mozilla's experimental report feature, download tokens, trust warnings and FxA changes are not included
