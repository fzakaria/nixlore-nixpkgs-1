From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.10.1 -> 1.10.1-unstable-2024-04-02
Date: Wed, 03 Apr 2024 07:51:17 +0000
Message-ID: <301154.rc1549117055@nixpkgs.nixlore.dev>
In-Reply-To: <301154.rc1549089861@nixpkgs.nixlore.dev>
References: <301154@nixpkgs.nixlore.dev> <301154.rc1549089861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301154#discussion_r1549117055
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
> @@ -1,17 +1,19 @@
> [...]
>  , nix
>  , ronn
>  }:
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "vulnix";
> -  version = "1.10.1";
> +  version = "unstable-2024-04-02";

Fixed in https://github.com/NixOS/nixpkgs/commit/b213b627a9c9db6a9610566ffb03eae08837b7da
