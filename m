From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Mon, 30 Sep 2024 02:33:53 +0000
Message-ID: <319403.rc1780330742@nixpkgs.nixlore.dev>
In-Reply-To: <319403.patch.281176b9bf0b@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev> <319403.patch.281176b9bf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#discussion_r1780330742
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
> @@ -0,0 +1,106 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3,

Because of splicing dark magic, use `python3Packages` instead of `python3.pkgs`.

If you need the python interpreter, use `python3Packages.python`.
