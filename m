From: "Panky-codes" <Panky-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:02:58 +0000
Message-ID: <321521.rc1650532251@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650484253@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650484253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650532251
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "vmctl";
> +    rev = "5b6b7084b8cba06b474c0e020df965237f2c832c";
> +    sha256 = "sha256-yDgaY2RJXBjWkMSQb4JaJzMGLFzowfOGixSRzzv2iIk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    bash
> +    shellcheck

This is a good point. But the problem is, the check target is triggered even if I do just a `make`. I think I should patch the Makefile to not make it the default target somehow. I need to check the Makefile syntax how to do it.
