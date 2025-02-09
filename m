From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Sun, 09 Feb 2025 16:26:47 +0000
Message-ID: <380398.rc1948143954@nixpkgs.nixlore.dev>
In-Reply-To: <380398.rc1948139933@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev> <380398.rc1948139933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#discussion_r1948143954
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts/package.nix.orig b/pkgs/by-name/tt/tts/package.nix.orig
> @@ -0,0 +1,210 @@
> [...]
> +  espeak-ng,
> +  tts,
> +<<<<<<< HEAD
> +  addBinToPathHook,
> +  writableTmpDirAsHomeHook,
> +=======
> +  nix-update-script,
> +>>>>>>> f557e19b553b (tts: add generic nix-update-script)

Looks like this file wasn't meant to be part of the PR at all? Note the `.nix.orig` extension
