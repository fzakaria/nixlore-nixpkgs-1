From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold-bob: init at 1.10.1
Date: Fri, 08 Aug 2025 06:13:19 +0000
Message-ID: <408995.rc2262025995@nixpkgs.nixlore.dev>
In-Reply-To: <408995.patch.e7fe6da18dae@nixpkgs.nixlore.dev>
References: <408995@nixpkgs.nixlore.dev> <408995.patch.e7fe6da18dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408995#discussion_r2262025995
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold-bob/package.nix b/pkgs/by-name/de/defold-bob/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  libXtst,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "defold-bob";
> +  version = "1.10.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/defold/defold/releases/download/${version}/bob.jar";

```suggestion
    url = "https://github.com/defold/defold/releases/download/${finalAttrs.version}/bob.jar";
```
