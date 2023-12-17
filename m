From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-pip-generator: init at unstable-2023-11-27
Date: Sun, 17 Dec 2023 23:57:08 +0000
Message-ID: <274751.rc1429316656@nixpkgs.nixlore.dev>
In-Reply-To: <274751@nixpkgs.nixlore.dev>
References: <274751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274751#discussion_r1429316656
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flatpak-pip-generator/default.nix b/pkgs/development/tools/flatpak-pip-generator/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, python311Packages
> +, fetchFromGitHub
> +, makeWrapper
> +}:
> +
> +python311Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
Any reason why `python311` is needed instead of `python3`?
