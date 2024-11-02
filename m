From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:39:55 +0000
Message-ID: <353157.rc1826599284@nixpkgs.nixlore.dev>
In-Reply-To: <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826599284
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "asmc";
> +    rev = "7dda9a180031c3723e270e0b6f51f4d8b73004a9";
> +    hash = "sha256-Uk9K8m8r9stetIlUoVfBlayeDZSDvt1EmTI68W8dwso=";
> +  };
> +
> +  makeFlags = [
> +    "-C"
> +    "source/asmc"

Can't we change the directory prior to the build using `sourceRoot`?
