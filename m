From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Fri, 06 Jun 2025 10:25:09 +0000
Message-ID: <406393.rc2131942956@nixpkgs.nixlore.dev>
In-Reply-To: <406393.rc2131771250@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.rc2131771250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2131942956
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = voxinput;
> +      command = "voxinput ver";
> +      version = "v${finalAttrs.version}";
> +    };
> +  };

OK :+1:
