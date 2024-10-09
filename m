From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: 6.8.3 -> 6.8.6
Date: Wed, 09 Oct 2024 23:53:01 +0000
Message-ID: <347606.rc1794401301@nixpkgs.nixlore.dev>
In-Reply-To: <347606.patch.4f9f7f80a3e1@nixpkgs.nixlore.dev>
References: <347606@nixpkgs.nixlore.dev> <347606.patch.4f9f7f80a3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347606#discussion_r1794401301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -15,19 +16,20 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ setuptools ];
>  
>    propagatedBuildInputs = [
>      packaging
>      setuptools
> +    setuptools-scm

Why is this propagated?
