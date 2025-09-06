From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sat, 06 Sep 2025 09:37:06 +0000
Message-ID: <394668.rc2326715071@nixpkgs.nixlore.dev>
In-Reply-To: <394668.patch.4b567a39f115@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.patch.4b567a39f115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2326715071
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorHash = "sha256-XIfPL1BNA8mcQH+w4AhThh80gh/1vUjKDtFN97O5zqw=";
> +
> +  subPackages = [
> +    "cmd/ddns"
> +  ];
> +
> +  meta = with lib; {

same here, try to be more specific than doing `with lib;`

i.e. `lib.licenses.asl20`, `with lib.maintainers` & `lib.platforms`
