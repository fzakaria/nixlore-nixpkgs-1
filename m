From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 12:33:30 +0000
Message-ID: <346680.rc1791792047@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1789477987@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1789477987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1791792047
X-GitHub-Login: musjj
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

It's already in sync with the current `mozc` package in nixpkgs though:

https://github.com/NixOS/nixpkgs/blob/d74f0ecb14965cde6de0a0718509337ddac9058d/pkgs/by-name/mo/mozc/package.nix#L21

Though I believe that it should be generally ok even if it is a bit out-of-sync.
