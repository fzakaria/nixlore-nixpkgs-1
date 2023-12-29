From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 13:53:12 +0000
Message-ID: <277394.rc1438264203@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437948522@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437948522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1438264203
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, commandlines
> +, unittestCheckHook
> +, pexpect
> +, naked
> +, nix-update-script
> +}:
> +
> +buildPythonPackage rec {

why? the binary is already properly wrapped
