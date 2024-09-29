From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Sun, 29 Sep 2024 15:03:59 +0000
Message-ID: <339059.rc1780065841@nixpkgs.nixlore.dev>
In-Reply-To: <339059.rc1775091854@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.rc1775091854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1780065841
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "auth-v(.*)"
> +    ];
> +  };

The new update script now filters out `sqlite3_flutter_libs`.
