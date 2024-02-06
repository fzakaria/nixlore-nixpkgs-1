From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 06:33:30 +0000
Message-ID: <278526.rc1479281707@nixpkgs.nixlore.dev>
In-Reply-To: <278526.r1864373986@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.r1864373986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1479281707
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overseerr/default.nix b/pkgs/servers/overseerr/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  distPhase = "true";
> +
> +  meta = {
> +    description = "Request management and media discovery tool for the Plex ecosystem";
> +    homepage = "https://github.com/sct/overseerr";
> +    license = lib.licenses.mit;
> +    mainProgram = "start";

```suggestion
    mainProgram = "overseer";
```
This is meant to be the name of the binary in `$out/bin/` or `$bin/bin/`
