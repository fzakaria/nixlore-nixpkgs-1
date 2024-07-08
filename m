From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Mon, 08 Jul 2024 22:29:19 +0000
Message-ID: <325656.rc1669401021@nixpkgs.nixlore.dev>
In-Reply-To: <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev> <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#discussion_r1669401021
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "dwlb";
> +  version = "unstable-2024-05-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "kolunmi";
> +    repo = "dwlb";
> +    rev = "master";

```suggestion
    rev = "0daa1c1fdd82c4d790e477bf171e23ca2fdfa0cb";
```

You need to "pin" the package to a certain commit if it's going to be an unstable version
