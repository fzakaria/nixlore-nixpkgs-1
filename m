From: "judemille" <judemille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Thu, 14 Dec 2023 01:30:13 +0000
Message-ID: <272954.rc1426065299@nixpkgs.nixlore.dev>
In-Reply-To: <272954.rc1425088498@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.rc1425088498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1426065299
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -418,26 +416,26 @@ in rec {
>      src = fetchFromGitHub {
>        owner = "tmux-plugins";
>        repo = "tmux-online-status";
> -      rev = "ea86704ced8a20f4a431116aa43f57edcf5a6312";

Looks like it did indeed have an invalid version before. I'll change the version to follow that convention.
