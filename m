From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 23:07:54 +0000
Message-ID: <332586.rc1704708649@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704703158@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704703158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704708649
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  swiftPackages,
> +  fetchFromGitHub,
> +  stdenv,
> +}:
> +
> +# This isn’t just useful for fuzzing; it can also be used to explicitly

I'm not against it, just to clarify why I wrote this: this comment is intended for fellow nixpkgs maintainers who might come across this package in the future and ask "why do we have this fuzzer in nixpkgs?" Well, "A: because it's actually useful as a stand-alone tool." But that's not how the tool describes itself, that's just my reason for adding it.

If that kind of editorializing is allowed in longDescription I'm happy to move it there.
