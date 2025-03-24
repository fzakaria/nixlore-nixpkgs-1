From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-preview: init at 6.4.0, xreader: enable introspection
Date: Mon, 24 Mar 2025 23:26:38 +0000
Message-ID: <391701.rc2011055363@nixpkgs.nixlore.dev>
In-Reply-To: <391701.patch.5f653f9640bf@nixpkgs.nixlore.dev>
References: <391701@nixpkgs.nixlore.dev> <391701.patch.5f653f9640bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391701#discussion_r2011055363
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "nemo-preview";
> +  version = "6.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxmint";
> +    repo = "nemo-extensions";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```
