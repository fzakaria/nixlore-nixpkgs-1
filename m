From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zebrafy: init at 1.2.2
Date: Thu, 20 Feb 2025 04:51:25 +0000
Message-ID: <383543.rc1962855417@nixpkgs.nixlore.dev>
In-Reply-To: <383543.patch.b2345d6680fc@nixpkgs.nixlore.dev>
References: <383543@nixpkgs.nixlore.dev> <383543.patch.b2345d6680fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383543#discussion_r1962855417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zebrafy/default.nix b/pkgs/development/python-modules/zebrafy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "miikanissi";
> +    repo = "zebrafy";
> +    tag = version;
> +    hash = "sha256-B8jrFQh5swDMfYjdMcY0Hh2VAzknDwarDKVAML6F2r4=";
> +  };
> +
> +  build-system = [
> +    setuptools

```suggestion
    setuptools
    setuptools-scm
```
