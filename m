From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-bootc: init at 0.1.2
Date: Fri, 24 Jan 2025 21:35:23 +0000
Message-ID: <376469.rc1929256093@nixpkgs.nixlore.dev>
In-Reply-To: <376469.rc1929161913@nixpkgs.nixlore.dev>
References: <376469@nixpkgs.nixlore.dev> <376469.rc1929161913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376469#discussion_r1929256093
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-bootc/package.nix b/pkgs/by-name/po/podman-bootc/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildInputs = [
> +    libvirt
> +    libisoburn
> +  ];
> +
> +  # All tests depend on booting virtual machines, which is infeasible here.
> +  doCheck = false;
> +

Nice, didn't see any completions in upstream but they use https://pkg.go.dev/github.com/spf13/cobra.
