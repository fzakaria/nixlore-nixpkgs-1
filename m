From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnlfmt: 0.3.1 -> 0.3.2
Date: Sun, 20 Oct 2024 13:18:50 +0000
Message-ID: <349207.rc1807819755@nixpkgs.nixlore.dev>
In-Reply-To: <349207.patch.d977b90826b5@nixpkgs.nixlore.dev>
References: <349207@nixpkgs.nixlore.dev> <349207.patch.d977b90826b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349207#discussion_r1807819755
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fnlfmt/default.nix b/pkgs/development/tools/fnlfmt/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "fnlfmt";
> -  version = "0.3.1";
> +  version = "0.3.2";
>  
>    src = fetchFromSourcehut {
>      owner = "~technomancy";
>      repo = pname;

```suggestion
    repo = “fnlfmt”;
```
