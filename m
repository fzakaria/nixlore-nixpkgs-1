From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Thu, 31 Oct 2024 09:19:52 +0000
Message-ID: <320599.rc1824130592@nixpkgs.nixlore.dev>
In-Reply-To: <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1824130592
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpsample/default.nix b/pkgs/development/python-modules/fpsample/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dependencies = [ numpy ];
> +
> +  pythonImportsCheck = [ "fpsample" ];
> +
> +  meta = {
> +    description = "Python efficient farthest point sampling (FPS) library. Compatible with numpy";
> +    homepage = "https://github.com/leonardodalinky/fpsample";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://github.com/leonardodalinky/fpsample";
    changelog = "https://github.com/leonardodalinky/fpsample/releases/tag/v${version}";
    license = lib.licenses.mit;
```
