From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: init at 1.8.1
Date: Sun, 10 Nov 2024 14:11:11 +0000
Message-ID: <348118.rc1835705297@nixpkgs.nixlore.dev>
In-Reply-To: <348118.patch.4e23975dafc6@nixpkgs.nixlore.dev>
References: <348118@nixpkgs.nixlore.dev> <348118.patch.4e23975dafc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348118#discussion_r1835705297
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Experimental GUI application to manage VRChat Unity Projects";
> +    homepage = "https://github.com/vrc-get/vrc-get";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Scrumplex ];
> +    # aarch64-linux: Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.

Did you build this via Nix? It seems odd that the rustup target is not available.
