From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: init at 0.0.86, nixos/paretosecurity: init
Date: Tue, 18 Mar 2025 11:08:49 +0000
Message-ID: <390920.rc2000797839@nixpkgs.nixlore.dev>
In-Reply-To: <390920.rc2000732419@nixpkgs.nixlore.dev>
References: <390920@nixpkgs.nixlore.dev> <390920.rc2000732419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390920#discussion_r2000797839
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # tests do network access, fix pending
> +  doCheck = false;
> +
> +  vendorHash = "sha256-XK5ma3c84OakVYEVkEropiNU1KaZsdPpiYw0dkTdfdY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

Thanks!
