From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:52:45 +0000
Message-ID: <355563.rc1848720770@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.6fef59bf2652@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.6fef59bf2652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848720770
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyevermizer/default.nix b/pkgs/development/python-modules/pyevermizer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyevermizer" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Python wrapper for Secret of Evermore Randomizer";
> +    homepage = "https://github.com/black-sliver/pyevermizer";

```suggestion
    homepage = "https://github.com/black-sliver/pyevermizer";
    changelog = "https://github.com/black-sliver/pyevermizer/releases/tag/v${version}";
```
