From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powermode-indicator: init at unstable-2024-07-13
Date: Tue, 01 Oct 2024 20:25:59 +0000
Message-ID: <342080.rc1783490200@nixpkgs.nixlore.dev>
In-Reply-To: <342080.patch.6bc64ac03ad0@nixpkgs.nixlore.dev>
References: <342080@nixpkgs.nixlore.dev> <342080.patch.6bc64ac03ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342080#discussion_r1783490200
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powermode-indicator/package.nix b/pkgs/by-name/po/powermode-indicator/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pkg-config,
> +  gtkmm3,
> +  glibmm,
> +  libappindicator,
> +}:
> +stdenv.mkDerivation {
> +  pname = "powermode-indicator";
> +  version = "unstable-2024-07-13";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

```suggestion
  version = "0-unstable-2024-07-13";
```
