From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansilove: init at 4.2.0
Date: Wed, 06 Mar 2024 20:32:43 +0000
Message-ID: <293143.rc1515120564@nixpkgs.nixlore.dev>
In-Reply-To: <293143.patch.1d8362ecd5db@nixpkgs.nixlore.dev>
References: <293143@nixpkgs.nixlore.dev> <293143.patch.1d8362ecd5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293143#discussion_r1515120564
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansilove/package.nix b/pkgs/by-name/an/ansilove/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ansilove";
> +  version = "4.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ansilove";
> +    repo = pname;

```suggestion
    repo = "ansilove";
```
`repo = pname` is discouraged.
