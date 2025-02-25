From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: init at 0-unstable-2025-02-17
Date: Tue, 25 Feb 2025 09:53:34 +0000
Message-ID: <383186.rc1969406911@nixpkgs.nixlore.dev>
In-Reply-To: <383186.patch.df9b5b808a33@nixpkgs.nixlore.dev>
References: <383186@nixpkgs.nixlore.dev> <383186.patch.df9b5b808a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383186#discussion_r1969406911
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  # Enable once the first real release tag is added
> +  # passthru.updateScript = nix-update-script {
> +  #   extraArgs = [
> +  #     "--version-regex"
> +  #     "v(3.*)"
> +  #   ];
> +  # };

Maybe we can use `--version=branch` for now, which will update to the latest commit on the default branch
