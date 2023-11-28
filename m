From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Tue, 28 Nov 2023 09:59:37 +0000
Message-ID: <261704.rc1407506950@nixpkgs.nixlore.dev>
In-Reply-To: <261704.patch.070bcf9da438@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.patch.070bcf9da438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1407506950
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dublin-traceroute.nix b/nixos/modules/programs/dublin-traceroute.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  options = {
> +    programs.dublin-traceroute = {
> +      enable = mkEnableOption (mdDoc ''
> +      dublin-traceroute, add it to the global environment and configure a setcap wrapper for it.
> +      '');
> +
> +      package = mkPackageOptionMD pkgs "dublin-traceroute" { };

Now that we're past 23.05, this can probably be changed back to it's non-MD alias.

```suggestion
      package = mkPackageOption pkgs "dublin-traceroute" { };
```
