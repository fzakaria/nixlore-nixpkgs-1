From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 22 Mar 2024 20:05:01 +0000
Message-ID: <277394.rc1536140842@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437948522@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437948522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1536140842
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

Done in binary way
