From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Tue, 06 May 2025 18:54:01 +0000
Message-ID: <401584.rc2076072406@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2076070797@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2076070797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2076072406
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "desktop";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-sGbjFPidPncCu9LqaeClrXoKQUzhbR1XbX8RoLuz+N8=";
> +  };
> +
> +  buildInputs = [
> +    kdePackages.extra-cmake-modules
> +    kdePackages.qtbase

I'm gonna try with qt6.qtbase iirc it failed on me when I tried it out but worth retrying it
