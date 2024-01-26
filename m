From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-bare: init at 2021-04-06
Date: Fri, 26 Jan 2024 20:05:06 +0000
Message-ID: <283654.rc1468095764@nixpkgs.nixlore.dev>
In-Reply-To: <283654.patch.ad61414046a2@nixpkgs.nixlore.dev>
References: <283654@nixpkgs.nixlore.dev> <283654.patch.ad61414046a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283654#discussion_r1468095764
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-bare/package.nix b/pkgs/by-name/go/go-bare/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = "sha256-OhJb/q1XJ/U/AvCcCXw2Ll86UKlkHGuURHS5J6aXNTs=";
> +
> +  subPackages = [ "cmd/gen" ];
> +
> +  meta = with lib; {
> +    description = "An implementation of the BARE message format for Go.";
> +    mainProgram = "bin/gen";

Should be just
```suggestion
    mainProgram = "gen";
```
