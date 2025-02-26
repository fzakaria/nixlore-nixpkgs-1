From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: init at 0-unstable-2025-02-17
Date: Wed, 26 Feb 2025 08:26:30 +0000
Message-ID: <383186.rc1971141776@nixpkgs.nixlore.dev>
In-Reply-To: <383186.rc1969406911@nixpkgs.nixlore.dev>
References: <383186@nixpkgs.nixlore.dev> <383186.rc1969406911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383186#discussion_r1971141776
X-GitHub-Login: oddlama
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

Sure, done
