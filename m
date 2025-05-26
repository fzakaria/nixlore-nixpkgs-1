From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprdock: init at 0.4.3
Date: Mon, 26 May 2025 21:43:34 +0000
Message-ID: <411193.rc2107872684@nixpkgs.nixlore.dev>
In-Reply-To: <411193.patch.e954d4611c53@nixpkgs.nixlore.dev>
References: <411193@nixpkgs.nixlore.dev> <411193.patch.e954d4611c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411193#discussion_r2107872684
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprdock/package.nix b/pkgs/by-name/hy/hyprdock/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Docking program for Hyprland with acpid socket";
> +    homepage = "https://github.com/Xetibo/${pname}";
> +    changelog = "https://github.com/Xetibo/${pname}/releases/tag/${version}";
> +    license = licenses.gpl3;

The license is currently gpl3 only, I might change that at some point though. 
(oh I mismatched it in cargo.toml and the actual headers, great. Let's go with the later then and I can change the cargo license later)
