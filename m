From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 10:15:52 +0000
Message-ID: <371092.rc2187056128@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187028437@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187028437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187056128
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    sha256 = "sha256-sQaIRgJgTLEci7kEJSsiGen/0jWSsyICqB5Ynk6XNu4=";
> +  };
> +  frigg = fetchFromGitHub {
> +    owner = "managarm";
> +    repo = "frigg";
> +    rev = "ea0e9b5ea709b0c1b3e72ffc5de7019ca46ef427";
> +    sha256 = "sha256-YmnyAdSmEJxGpvKy9pXXBWnNAY6XUcJIBBjU6VSW9Q0=";
> +  };

Packaging `freestnd-*-hdrs` separately would benefit the homebrew OSdev community that builds their OSes with Nix. For now, seemingly that is only me. I followed the thinking of "it deserves to be in nixpkgs if it would be used by more than one person" so I didn't do it but I can package them separately if that's preferred.

Packaging `frigg` separately would be helpful for building Managarm and building software targeting Managarm. I intend on doing both in nixpkgs in the future. I'll move it to a separate package
