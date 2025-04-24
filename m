From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2025.4.22
Date: Thu, 24 Apr 2025 21:35:40 +0000
Message-ID: <395047.rc2059270620@nixpkgs.nixlore.dev>
In-Reply-To: <395047.patch.37914c29bee4@nixpkgs.nixlore.dev>
References: <395047@nixpkgs.nixlore.dev> <395047.patch.37914c29bee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395047#discussion_r2059270620
X-GitHub-Login: 0xda157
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

small nit
```suggestion
      homepage = "https://www.olivetin.app/";
      downloadPage = "https://github.com/OliveTin/OliveTin";
```
