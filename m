From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansilove: init at 4.2.0
Date: Wed, 06 Mar 2024 20:33:16 +0000
Message-ID: <293143.rc1515121075@nixpkgs.nixlore.dev>
In-Reply-To: <293143.patch.e589ae9304d4@nixpkgs.nixlore.dev>
References: <293143@nixpkgs.nixlore.dev> <293143.patch.e589ae9304d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293143#discussion_r1515121075
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libansilove";
> +  version = "1.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ansilove";
> +    repo = pname;

```suggestion
    repo = "libansilove";
```
