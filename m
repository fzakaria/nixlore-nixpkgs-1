From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Fri, 09 Feb 2024 18:21:59 +0000
Message-ID: <284812.rc1484664023@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1484664023
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,54 @@
> [...]
> +    programs.nist-feed = {
> +      enable = mkEnableOption (mdDoc "NIST Feed, which notifies you about the newest published CVEs");
> +      package = mkPackageOption pkgs "nist-feed" { };
> +      extraArgs = mkOption {
> +        type = types.str;
> +        default = "-l -s CRITICAL";
> +        description = mdDoc ''
> +          Arguments to provide to NIST-Feed, see a full list at https://github.com/D3vil0p3r/NIST-Feed/blob/main/README.md#nist-feed

```suggestion
          Arguments to provide to NIST-Feed, see a full list at
          <https://github.com/D3vil0p3r/NIST-Feed/blob/main/README.md#nist-feed>
```
