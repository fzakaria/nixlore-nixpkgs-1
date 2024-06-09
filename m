From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syshud: init at 0-unstable-2024-06-20
Date: Sun, 09 Jun 2024 06:13:24 +0000
Message-ID: <318440.rc1632176734@nixpkgs.nixlore.dev>
In-Reply-To: <318440.rc1632175401@nixpkgs.nixlore.dev>
References: <318440@nixpkgs.nixlore.dev> <318440.rc1632175401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318440#discussion_r1632176734
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysvol/package.nix b/pkgs/by-name/sy/sysvol/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    extraArgs = [ "--version" "branch" ];
> +  };
> +
> +  meta = {
> +    description = "A basic GTK4 volume indicator";
> +    mainProgram = "sysvol";
> +    homepage = "https://github.com/System64fumo/sysvol";
> +    license = lib.licenses.wtfpl;

the author told me to use WTFPL [here](https://github.com/System64fumo/sysvol/issues/1#issuecomment-2156329173).
