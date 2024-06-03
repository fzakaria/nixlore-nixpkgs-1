From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 11:13:56 +0000
Message-ID: <316252.rc1624243204@nixpkgs.nixlore.dev>
In-Reply-To: <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev> <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#discussion_r1624243204
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Command line tool to view objects (json/yaml/toml) in TUI tree widget";
> +    homepage = "https://github.com/fioncat/otree";
> +    changelog = "https://github.com/fioncat/otree/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "otree";
> +    maintainers = with lib.maintainers; [ anas ];
> +    platforms = with lib.platforms; unix ++ windows;
> +    broken = stdenv.isDarwin; # needing some apple_sdk packages

See comment about darwin specific `buildInputs` above:
```suggestion
```
