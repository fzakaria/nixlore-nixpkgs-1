From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellytui: init at 0.1.5
Date: Tue, 27 May 2025 08:26:32 +0000
Message-ID: <410908.rc2108567364@nixpkgs.nixlore.dev>
In-Reply-To: <410908.patch.19ab30919ff0@nixpkgs.nixlore.dev>
References: <410908@nixpkgs.nixlore.dev> <410908.patch.19ab30919ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410908#discussion_r2108567364
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellytui/package.nix b/pkgs/by-name/je/jellytui/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "tyrantlink";
> +    repo = "jellytui";
> +    rev = "7b10490261672d750af2e3483b88f7daf017afb6";
> +    hash = "sha256-cMSZDSN2qnTeKL3ZcNVRtS45Xa1kEcps9WpWuWruX/0=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Ask upstream to provide a Cargo.lock
