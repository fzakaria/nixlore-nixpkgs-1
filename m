From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyncy: init at 0.2.0
Date: Sat, 21 Jun 2025 09:09:03 +0000
Message-ID: <413161.rc2159984813@nixpkgs.nixlore.dev>
In-Reply-To: <413161.rc2159980816@nixpkgs.nixlore.dev>
References: <413161@nixpkgs.nixlore.dev> <413161.rc2159980816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413161#discussion_r2159984813
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsyncy/package.nix b/pkgs/by-name/rs/rsyncy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-vexWkbUQdkWrDJVvu2T4z4hbiCANuW0qLNFNSiTmYtY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.appVersion=${finalAttrs.version}"

Interesting. What does `versionCheckProgramArg = " ";` do?
