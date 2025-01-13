From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Mon, 13 Jan 2025 20:15:44 +0000
Message-ID: <373536.rc1913756125@nixpkgs.nixlore.dev>
In-Reply-To: <373536.patch.934768bf103f@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev> <373536.patch.934768bf103f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#discussion_r1913756125
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -10,20 +10,32 @@ let
> [...]
> +    x86_64-linux = fetchurl {
> +      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-x86_64.AppImage";
> +      hash = "sha256-eOZuofnpED9F6wic0S9m933Tb7Gq7cb/v0kRDltvFVg=";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-arm64.AppImage";
> +      hash = "sha256-mxq7tQJfDccE0QsZDZbaFUKO0Xc141N00ntX3oEYRcc=";
> +    };

```suggestion
  hashes = {
    x86_64-linux = "sha256-eOZuofnpED9F6wic0S9m933Tb7Gq7cb/v0kRDltvFVg=";
    aarch64-linux = "sha256-mxq7tQJfDccE0QsZDZbaFUKO0Xc141N00ntX3oEYRcc=";
  };
```
