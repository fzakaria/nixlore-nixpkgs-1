From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neonmodem: init at 1.0.4
Date: Mon, 18 Nov 2024 13:28:18 +0000
Message-ID: <290467.rc1846584375@nixpkgs.nixlore.dev>
In-Reply-To: <290467.patch.66563e14b962@nixpkgs.nixlore.dev>
References: <290467@nixpkgs.nixlore.dev> <290467.patch.66563e14b962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290467#discussion_r1846584375
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-EGltrOKPHpgRNYspIv7LuGJ6SvCtp7TGap/DBa8yHZg=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "A BBS-style command line client for many backends";

```suggestion
    description = "BBS-style command line client for many backends";
```
