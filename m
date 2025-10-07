From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 20:05:25 +0000
Message-ID: <416436.rc2411766383@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2411519707@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2411519707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411766383
X-GitHub-Login: musjj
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

Are you suggesting that `fontconfig` should be removed here?
