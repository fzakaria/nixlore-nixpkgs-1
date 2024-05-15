From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 16:53:17 +0000
Message-ID: <311836.rc1601969250@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601219030@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601219030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601969250
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "9.2";
> +  noCC = true;
> +
> +  buildInputs = [ ];
> +  nativeBuildInputs = [
> +    bsdSetupHook
> +    netbsdSetupHook
> +    rsync

NetBSD's combining the extra paths, which is not as good as what we did for FreeBSD and OpenBSD. We should really (**edit** at some future point) switch it over to the same way of doing things as the others at some point.
