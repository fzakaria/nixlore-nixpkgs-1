From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinokio: init at 1.3.4
Date: Tue, 16 Jul 2024 12:19:38 +0000
Message-ID: <323643.rc1679290630@nixpkgs.nixlore.dev>
In-Reply-To: <323643.patch.0080e2b77e9f@nixpkgs.nixlore.dev>
References: <323643@nixpkgs.nixlore.dev> <323643.patch.0080e2b77e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323643#discussion_r1679290630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinokio/package.nix b/pkgs/by-name/pi/pinokio/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  version = "1.3.4";
> +  src = fetchurl {
> +    x86_64-darwin = {
> +      url = "https://github.com/pinokiocomputer/${pname}/releases/download/${version}/Pinokio-${version}.dmg";
> +      hash = "sha256-Il5zaVWu4icSsKmMjU9u1/Mih34fd+xNpF1nkFAFFGo=";
> +    };
> +    x86_64-linux = {
> +      url = "https://github.com/pinokiocomputer/${pname}/releases/download/${version}/Pinokio-${version}.AppImage";

```suggestion
      url = "https://github.com/pinokiocomputer/pinokio/releases/download/${version}/Pinokio-${version}.dmg";
      hash = "sha256-Il5zaVWu4icSsKmMjU9u1/Mih34fd+xNpF1nkFAFFGo=";
    };
    x86_64-linux = {
      url = "https://github.com/pinokiocomputer/pinokio/releases/download/${version}/Pinokio-${version}.AppImage";
```
