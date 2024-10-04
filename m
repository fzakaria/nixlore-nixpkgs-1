From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Fri, 04 Oct 2024 13:52:50 +0000
Message-ID: <314934.rc1787755137@nixpkgs.nixlore.dev>
In-Reply-To: <314934.rc1787685436@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.rc1787685436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1787755137
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +let
> +  pname = "pyfa";
> +  version = "2.60.0";
> +  src = fetchurl {
> +    url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
> +    name = "pyfa-${version}";
> +    sha256 = "sha256-bPInlYtsHtLk3AkF8Bf9CgJUAX7zRvdb6qO11MzF3eE=";

Just replace the sha256 attribute key with hash.

So "hash ="
