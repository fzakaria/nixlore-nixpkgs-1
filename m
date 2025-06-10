From: "e-tho" <e-tho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwmenu: init at 0.2.0
Date: Tue, 10 Jun 2025 14:16:51 +0000
Message-ID: <412301.rc2138031596@nixpkgs.nixlore.dev>
In-Reply-To: <412301.rc2137078752@nixpkgs.nixlore.dev>
References: <412301@nixpkgs.nixlore.dev> <412301.rc2137078752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412301#discussion_r2138031596
X-GitHub-Login: e-tho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwmenu/package.nix b/pkgs/by-name/iw/iwmenu/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-F1w2Lp0/iXUHh0PXAZ/wD78C2uVtAcWlEKqBI5I/hnE=";
> +  };
> +
> +  cargoHash = "sha256-NjA8n11pOytXsotEQurYxDHPhwXG5vpdlyscmVUIzfA=";
> +
> +  buildInputs = [
> +    dbus
> +    iwd

Refer to the flake if needed, it only includes what's essential for the build. Dependencies are also listed in the README, along with why they're included. `iwmenu` doesn't need `dbus` as a build dependency, but `bzmenu` does.
