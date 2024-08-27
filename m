From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Tue, 27 Aug 2024 17:26:13 +0000
Message-ID: <337490.rc1733268685@nixpkgs.nixlore.dev>
In-Reply-To: <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1733268685
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "homerours";
> +    repo = "jumper";
> +    rev = "264f291754a99ea4aa44d05e6a1a0f4b9159fc8c";
> +    hash = "sha256-6++r0mBrV+KhQc7WRiKd8l52CKJUcvzPFqe4S6O6J84=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgs.which # removes comp warning

Just like with `fetchFromGitHub`, `which` can be put as an entry into the top attrset and then it can be used without `pkgs.`

The same is true for `fzf`
