From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Tue, 06 May 2025 19:05:07 +0000
Message-ID: <401584.rc2076087383@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2076086093@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2076086093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2076087383
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "opencloud-eu";
> +    repo = "desktop";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-sGbjFPidPncCu9LqaeClrXoKQUzhbR1XbX8RoLuz+N8=";
> +  };
> +
> +  buildInputs = [
> +    # using kdePackages.extra-cmake-modules since it's not on qt6

okay makes sense just wanted to be very clear on that but I guess you are right
