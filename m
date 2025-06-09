From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852bu: unstable-2024-05-25 -> unstable-2025-05-18; unbreak
Date: Mon, 09 Jun 2025 06:17:09 +0000
Message-ID: <410551.r2908950111@nixpkgs.nixlore.dev>
In-Reply-To: <410551@nixpkgs.nixlore.dev>
References: <410551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410551#pullrequestreview-2908950111
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from a few small things, the changes look good to me.

> We've disabled aarch64 support for rtl8852au in #410672. Not sure if it's applicable on this package.

Yes, it seems to me like we need to do the same here as well.
