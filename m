From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bilibili-api-python: init
Date: Sun, 26 May 2024 00:11:51 +0000
Message-ID: <314645.rc1614967125@nixpkgs.nixlore.dev>
In-Reply-To: <314645@nixpkgs.nixlore.dev>
References: <314645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314645#discussion_r1614967125
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -453,6 +453,7 @@ mapAliases ({
>    querystring_parser = querystring-parser; # added 2024-01-07
>    qcodes-loop = throw "qcodes-loop has been removed due to deprecation"; # added 2023-11-30
>    qiskit-aqua = throw "qiskit-aqua has been removed due to deprecation, with its functionality moved to different qiskit packages";
> +  qrcode_terminal = qrcode-terminal; # added 2024-05-26

```suggestion
```
alias is needed when a package name is changed on nixpkgs. Since this is a new package, you do not need to add an alias.
