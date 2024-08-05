From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 23:05:32 +0000
Message-ID: <332586.rc1704707535@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704704222@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704704222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704707535
X-GitHub-Login: hraban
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

This software has no releases or tags. Is there a better way to do this? I'm all ears, just thought this was my only option.
