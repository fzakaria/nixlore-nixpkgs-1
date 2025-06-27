From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Fri, 27 Jun 2025 13:32:43 +0000
Message-ID: <414337.rc2172059391@nixpkgs.nixlore.dev>
In-Reply-To: <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2172059391
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,159 @@
> [...]
> +      # needs to be changed when newt-go changes to fosrl-newt
> +      package = lib.mkPackageOption pkgs "newt-go" { };
> +
> +      id = lib.mkOption {
> +        type = lib.types.int;
> +        default = null;
> +        description = ''
> +          The Newt-id that will be used to communicate to Pangolin. This is generated on site creation in the dashboard.

```suggestion
          The Newt ID that will be used to communicate to Pangolin. This is generated on site creation in the dashboard.
```
