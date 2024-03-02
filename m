From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartender: 4.2.21 -> 5.0.49
Date: Sat, 02 Mar 2024 06:18:04 +0000
Message-ID: <289901.rc1509895949@nixpkgs.nixlore.dev>
In-Reply-To: <289901.patch.4f4183671207@nixpkgs.nixlore.dev>
References: <289901@nixpkgs.nixlore.dev> <289901.patch.4f4183671207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289901#discussion_r1509895949
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
> @@ -1,33 +1,33 @@
>  { lib
>  , stdenvNoCC
>  , fetchurl
> -, undmg
> +, _7zz

ℹ️ #289900 adds a setup-hook to to unpack APFS DMGs using 7zz.
