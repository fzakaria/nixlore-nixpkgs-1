From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-23.11] telegram-desktop: 4.14.9 -> 4.16.1
Date: Mon, 08 Apr 2024 00:39:46 +0000
Message-ID: <301616.c2041673178@nixpkgs.nixlore.dev>
In-Reply-To: <301616@nixpkgs.nixlore.dev>
References: <301616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301616#issuecomment-2041673178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that Hydra started to fail while building Telegram for `x86_64-linux` about 3 days ago, before this backport was merged. Should I file a separate issue for it?
> 
> Sadly I can't build it myself (4GB of RAM and 3GB of swap, 4-threaded CPU) to check it out, but a different fella said that they succeeded on a more powerful machine.

Should be fixed by https://github.com/NixOS/nixpkgs/pull/302418
