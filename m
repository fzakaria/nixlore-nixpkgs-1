From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:34:58 +0000
Message-ID: <272954.rc1425088498@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425088498
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -418,26 +416,26 @@ in rec {
>      src = fetchFromGitHub {
>        owner = "tmux-plugins";
>        repo = "tmux-online-status";
> -      rev = "ea86704ced8a20f4a431116aa43f57edcf5a6312";

Did this one have an invalid version before? `ea86704ce` looks like it was made on 14. dec 2017

It does have tags, so maybe you could update the version to `1.0.0-unstable-2018-11-30`?

https://github.com/tmux-plugins/tmux-online-status/tags
