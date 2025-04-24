From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2025.4.22
Date: Thu, 24 Apr 2025 21:41:32 +0000
Message-ID: <395047.rc2059276020@nixpkgs.nixlore.dev>
In-Reply-To: <395047.rc2059270620@nixpkgs.nixlore.dev>
References: <395047@nixpkgs.nixlore.dev> <395047.rc2059270620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395047#discussion_r2059276020
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +      inherit gen webui;
> +      tests = { inherit (nixosTests) olivetin; };
> +      updateScript = ./update.sh;
> +    };
> +
> +    meta = {
> +      description = "Gives safe and simple access to predefined shell commands from a web interface";
> +      homepage = "https://www.olivetin.app/";

thx
