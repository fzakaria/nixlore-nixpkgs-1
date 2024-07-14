From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quodlibet: clean up, alternative fix for Python 3.12
Date: Sun, 14 Jul 2024 08:38:22 +0000
Message-ID: <326924.rc1677084613@nixpkgs.nixlore.dev>
In-Reply-To: <326924.patch.0c9abca0832a@nixpkgs.nixlore.dev>
References: <326924@nixpkgs.nixlore.dev> <326924.patch.0c9abca0832a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326924#discussion_r1677084613
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -59,79 +63,113 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    with python3.pkgs;
> +    [
> +      feedparser
> +      gst-python
> +      mutagen
> +      pycairo
> +      pygobject3
> +      setuptools

```suggestion
```
