From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tianshou: init at 1.1.0; sensai-utils: init at 1.4.0; rlcard: patch distutils; pettingzoo: fix dependencies
Date: Sun, 23 Feb 2025 15:00:40 +0000
Message-ID: <384526.rc1966805908@nixpkgs.nixlore.dev>
In-Reply-To: <384526.patch.4622ddb9cbb2@nixpkgs.nixlore.dev>
References: <384526@nixpkgs.nixlore.dev> <384526.patch.4622ddb9cbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384526#discussion_r1966805908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rlcard/default.nix b/pkgs/development/python-modules/rlcard/default.nix
> @@ -24,6 +24,15 @@ buildPythonPackage rec {
>      hash = "sha256-SWj6DBItQzSM+nioV54a350Li7tbBaVXsQxNAqVgB0k=";
>    };
>  
> +  patches = [
> +    # Remove distutils to make it compatible with Python 3.12

```suggestion
    # Remove distutils to make it compatible with Python 3.12
    # https://github.com/datamllab/rlcard/pull/323
```
