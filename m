From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 05 Mar 2024 08:53:16 +0000
Message-ID: <292527.rc1512385305@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1511902065@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1511902065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1512385305
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  # Needed for Zygote
> +  runtimeDependencies = [
> +    systemd
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +

I'm not sure I understand? Those phases are not needed for this derivation since we're not building from source.. do you want me to explicitly set the phases in the phases variable or do you want me to keep those phases anyway?
