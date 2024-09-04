From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] taler: 0.12 -> 0.13
Date: Wed, 04 Sep 2024 08:22:27 +0000
Message-ID: <338184.rc1743289145@nixpkgs.nixlore.dev>
In-Reply-To: <338184.rc1736277215@nixpkgs.nixlore.dev>
References: <338184@nixpkgs.nixlore.dev> <338184.rc1736277215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338184#discussion_r1743289145
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sync/package.nix b/pkgs/by-name/sy/sync/package.nix

AFAIK, libeufin is not directly a part of Taler, but is rather a separate thing that is just used by Taler.

From the https://git.taler.net/ page, we can see that it's not listed as a Taler component.
