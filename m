From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precious: init at 0.9.0
Date: Tue, 17 Jun 2025 03:47:55 +0000
Message-ID: <417404.rc2151261061@nixpkgs.nixlore.dev>
In-Reply-To: <417404.patch.e0b9903b79fa@nixpkgs.nixlore.dev>
References: <417404@nixpkgs.nixlore.dev> <417404.patch.e0b9903b79fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417404#discussion_r2151261061
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/precious/package.nix b/pkgs/by-name/pr/precious/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-moJk8bwMlYtfo+Iq/OcjJkQJQiirZ6oKSoATpW3KcQI=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-nvHP5/njvkXcI3QtFU4CijXaX5l4DabMMVzvktvFNvA=";
> +
> +  passthru.updateScript = nix-update-script { };
> +

Would be good to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
