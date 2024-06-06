From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {libratbag,openrazer-daemon,whipper}: fix typelib error
Date: Thu, 06 Jun 2024 08:31:47 +0000
Message-ID: <316717.c2151711650@nixpkgs.nixlore.dev>
In-Reply-To: <316717@nixpkgs.nixlore.dev>
References: <316717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316717#issuecomment-2151711650
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`targetcli`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/targetcli/default.nix) also seems to be affected similarly to the others, can we fix it there as well?

Only change needed in the package is adding `wrapGAppsNoGuiHook` to `nativeBuildInputs`.
