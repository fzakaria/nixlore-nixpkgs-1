From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on `staging-next`: `virtualboxHardened`
Date: Thu, 31 Oct 2024 16:41:36 +0000
Message-ID: <351413.c2450339879@nixpkgs.nixlore.dev>
In-Reply-To: <351413@nixpkgs.nixlore.dev>
References: <351413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351413#issuecomment-2450339879
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @emilazy and @skeuchel, you are my heroes!

P.S.: I tested [both](https://github.com/NixOS/nixpkgs/pull/352609) [PRs](https://github.com/NixOS/nixpkgs/pull/352610) (together, cherry-picked only recent [`staging-next`](https://github.com/NixOS/nixpkgs/tree/a37eba4c96ca51a50a2fb9ce70729f928a18034a)): `virtualboxHardened` builds and all `nixosTests.virtualbox` tests pass.

Edit: @FriedrichAltheide , you're very much my hero as well -- sorry, I overlooked you as author of https://github.com/NixOS/nixpkgs/pull/352609
