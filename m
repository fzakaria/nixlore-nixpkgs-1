From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 18:21:14 +0000
Message-ID: <416436.rc2411519707@nixpkgs.nixlore.dev>
In-Reply-To: <416436.patch.63318942338c@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.patch.63318942338c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411519707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    with pkgs;
> +    [
> +      plasticscm-client-gui-unwrapped
> +
> +      # Dependencies from the Debian package
> +      plasticscm-client-core-unwrapped
> +
> +      # Undocumented dependencies discovered from testing

```suggestion
      plasticscm-client-core-unwrapped

```
fontconfig is more a nixos issue as that just exists on Debian like systems
