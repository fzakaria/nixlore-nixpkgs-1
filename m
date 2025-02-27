From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] drum-machine: init at 1.0.0
Date: Thu, 27 Feb 2025 18:22:23 +0000
Message-ID: <382948.rc1974121871@nixpkgs.nixlore.dev>
In-Reply-To: <382948.patch.5f8081f5d321@nixpkgs.nixlore.dev>
References: <382948@nixpkgs.nixlore.dev> <382948.patch.5f8081f5d321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382948#discussion_r1974121871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drum-machine/package.nix b/pkgs/by-name/dr/drum-machine/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Modern and intuitive application for creating, playing, and managing drum patterns";
> +    homepage = "https://apps.gnome.org/DrumMachine";
> +    changelog = "https://github.com/Revisto/drum-machine/releases/tag/${src.tag}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = lib.teams.gnome-circle.members;

```
error: attribute 'gnome-circle' missing
```
