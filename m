From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 22:58:53 +0000
Message-ID: <332586.rc1704704222@nixpkgs.nixlore.dev>
In-Reply-To: <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704704222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "smc-fuzzer";
> +  version = "20201223";
> +
> +  src = fetchFromGitHub {
> +    repo = "smc-fuzzer";
> +    owner = "theopolis";
> +    rev = "ed60c4efeddea8a9778a976c49c650eee3840eac";

Why is not rev parameterized according to version here?
