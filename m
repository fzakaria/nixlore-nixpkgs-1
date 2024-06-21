From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krun: init at 0-unstable-2024-06-18
Date: Fri, 21 Jun 2024 15:35:52 +0000
Message-ID: <321359.rc1649126108@nixpkgs.nixlore.dev>
In-Reply-To: <321359.patch.ab4247be8c8d@nixpkgs.nixlore.dev>
References: <321359@nixpkgs.nixlore.dev> <321359.patch.ab4247be8c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321359#discussion_r1649126108
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krun/package.nix b/pkgs/by-name/kr/krun/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "krun";
> +  version = "0.0.0-unstable-2024-06-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "slp";

https://github.com/slp/krunvm seems to be outdated (last commit on `main` 2 years ago), while forked off https://github.com/containers/krunvm, which was last touched two weeks ago (by `slp`). Are you sure the upstream is correct?
