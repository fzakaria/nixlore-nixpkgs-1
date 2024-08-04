From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fontmake: modernize and add optional dependencies
Date: Sun, 04 Aug 2024 19:53:00 +0000
Message-ID: <332298.rc1703372243@nixpkgs.nixlore.dev>
In-Reply-To: <332298.patch.16b81d14daf1@nixpkgs.nixlore.dev>
References: <332298@nixpkgs.nixlore.dev> <332298.patch.16b81d14daf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332298#discussion_r1703372243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttfautohint-py/default.nix b/pkgs/development/python-modules/ttfautohint-py/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pythonImportsCheck = [ "ttfautohint" ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Command line utility and Python library that merges two UFO source format fonts into a single file";
> +    homepage = "https://github.com/fonttools/ttfautohint-py";

```suggestion
    homepage = "https://github.com/fonttools/ttfautohint-py";
    changelog = "https://github.com/fonttools/ttfautohint-py/releases/tag/v${version}";
```
