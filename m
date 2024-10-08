From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 17:00:49 +0000
Message-ID: <346680.rc1792223913@nixpkgs.nixlore.dev>
In-Reply-To: <346680.patch.b8c086008602@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.patch.b8c086008602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1792223913
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6514,18 +6514,7 @@ with pkgs;
> [...]
> -      mozcdic-ut-jawiki
> -      mozcdic-ut-neologd
> -      mozcdic-ut-personal-names
> -      mozcdic-ut-place-names
> -      mozcdic-ut-skk-jisyo
> -      mozcdic-ut-sudachidict
> -    ]; };
> +    inherit mozc mozc-ut;

Maybe this can be dropped as well? I believe they should be picked up by the `pkgs/by-name` system automatically
