From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 23:48:49 +0000
Message-ID: <332586.rc1704730701@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704714188@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704714188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704730701
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +# This isn’t just useful for fuzzing; it can also be used to explicitly
> +# communicate with the SMC.  That makes it useful in system management,
> +# e.g. querying / controlling charge status of an Apple laptop.
> +stdenv.mkDerivation {
> +  pname = "smc-fuzzer";
> +  version = "20201223";

Thanks I was looking for this but I couldn't find it anywhere. I ended up https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv here but gave up in the end.

I'll change it 👍
