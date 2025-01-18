From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Sat, 18 Jan 2025 07:41:53 +0000
Message-ID: <374527.rc1921001712@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.2cb408c0b029@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.2cb408c0b029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1921001712
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "scipopt-gcg";
> +  version = "370";
> +
> +  src = fetchFromGitHub {
> +    owner = "scipopt";
> +    repo = "gcg";
> +    rev = "v370";
> +    sha256 = "s7VmBWwDSGa7fAoydg54OHvulFWda8E48nEVsdCdQt8=";

```suggestion
    tag = "v${version}";
    hash = "s7VmBWwDSGa7fAoydg54OHvulFWda8E48nEVsdCdQt8=";
```
