From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: init at 3.0.0
Date: Thu, 17 Apr 2025 08:27:19 +0000
Message-ID: <397942.rc2048488961@nixpkgs.nixlore.dev>
In-Reply-To: <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
References: <397942@nixpkgs.nixlore.dev> <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397942#discussion_r2048488961
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  libXi,
> +  libXcursor,
> +  lua,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "skyemu";
> +  version = "3.0.0";

```suggestion
  version = "3-unstable-2025-02-23";
```
