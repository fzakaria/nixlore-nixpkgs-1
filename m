From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Mon, 03 Jun 2024 19:05:00 +0000
Message-ID: <315205.c2145922092@nixpkgs.nixlore.dev>
In-Reply-To: <315205@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#issuecomment-2145922092
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It *will* break the app for X11 users since the support for it has been [put behind the flag](https://github.com/wolfpld/tracy/blob/37aff70dfa50cf6307b3fee6074d627dc2929143/NEWS#L68-L75) since version `0.9.1`.

I'm fine with it now, but, uhm... yeah... Also, see https://github.com/wolfpld/tracy/issues/505.

Updating to v5 of `capstone` should probably work since this is the version used in the [AUR package](https://aur.archlinux.org/packages/tracy).
