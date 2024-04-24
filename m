From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 24 Apr 2024 12:43:02 +0000
Message-ID: <305586.rc1577819069@nixpkgs.nixlore.dev>
In-Reply-To: <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1577819069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +, transformers
> +, uvicorn
> +, watchdog
> +, gradio
> +, fetchurl
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
