From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Sun, 10 Nov 2024 09:29:09 +0000
Message-ID: <318195.rc1835637993@nixpkgs.nixlore.dev>
In-Reply-To: <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev> <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#discussion_r1835637993
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  # Make sure the final binary actually runs
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/electrs --version
> +  '';
> +
> +  meta = {
> +    description = "An efficient re-implementation of Electrum Server in Rust";

```suggestion
    description = "Efficient re-implementation of Electrum server in Rust";
```
