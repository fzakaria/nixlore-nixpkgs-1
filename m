From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Mon, 07 Oct 2024 04:41:46 +0000
Message-ID: <346680.rc1789477987@nixpkgs.nixlore.dev>
In-Reply-To: <346680.patch.936e9a7d5455@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.patch.936e9a7d5455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1789477987
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -1,129 +1,145 @@
> [...]
> +  python3,
> +  unzip,
> +}:
> +
> +buildBazelPackage {
>    pname = "fcitx5-mozc";
> -  version = "2.26.4220.102";
> +  version = "2.30.5544.102";

Just out of curiosity, does the version need to be in sync with mozc?
If so, maybe when there's an update to mozc we should wait until `fcitx-mozc` can be updated too, and update all at once.
