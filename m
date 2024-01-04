From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Thu, 04 Jan 2024 21:24:56 +0000
Message-ID: <278498.rc1442265752@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1442265752
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +maven.buildMavenPackage rec {
> +  pname = "bytecode-viewer";
> +  version = "2.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "Konloch";
> +    repo = pname;

https://github.com/NixOS/nixpkgs/issues/277994
```suggestion
    repo = "bytecode-viewer";
```
