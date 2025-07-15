From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: fix build
Date: Tue, 15 Jul 2025 10:17:53 +0000
Message-ID: <425200.rc2207076805@nixpkgs.nixlore.dev>
In-Reply-To: <425200.patch.3102d43169c7@nixpkgs.nixlore.dev>
References: <425200@nixpkgs.nixlore.dev> <425200.patch.3102d43169c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425200#discussion_r2207076805
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -20,6 +20,10 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-/jkZiCapmCLMp7WfgUmpsR8aNCfb3gBELlMYaC4e7zI=";
>    };
>  
> +  patches = [
> +    ./setuptools-sandbox.patch

```suggestion
    ./remove-setuptools-sandbox.patch
```
