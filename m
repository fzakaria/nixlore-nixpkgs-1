From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-compare: init at 20250223
Date: Sat, 29 Mar 2025 03:45:36 +0000
Message-ID: <341767.rc2019691385@nixpkgs.nixlore.dev>
In-Reply-To: <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
References: <341767@nixpkgs.nixlore.dev> <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341767#discussion_r2019691385
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "video-compare";
> +  version = "20250223";
> +
> +  src = fetchFromGitHub {
> +    owner = "pixop";
> +    repo = "video-compare";
> +    rev = version;

```suggestion
    tag = version;
```
