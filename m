From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundry: init at 0.3.0
Date: Mon, 06 Jan 2025 16:56:11 +0000
Message-ID: <371439.rc1904400863@nixpkgs.nixlore.dev>
In-Reply-To: <371439.rc1904365708@nixpkgs.nixlore.dev>
References: <371439@nixpkgs.nixlore.dev> <371439.rc1904365708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371439#discussion_r1904400863
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "foundry-rs";
> +    repo = "foundry";
> +    tag = "v${version}";
> +    hash = "sha256-SdxcNbe8/dNZ4JcxKksWmDBAvQorpC8ePvQgnyeKgxU=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;

No, this got lost when I discovered that there were no more Git dependencies during refactoring.
