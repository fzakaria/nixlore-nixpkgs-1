From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] exercise-timer: init at 1.8.1
Date: Wed, 23 Apr 2025 21:36:11 +0000
Message-ID: <399361.rc2056903180@nixpkgs.nixlore.dev>
In-Reply-To: <399361.patch.7f7924e0e4b6@nixpkgs.nixlore.dev>
References: <399361@nixpkgs.nixlore.dev> <399361.patch.7f7924e0e4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399361#discussion_r2056903180
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exercise-timer/package.nix b/pkgs/by-name/ex/exercise-timer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Timer app for high intensity interval training";
> +    homepage = "https://apps.gnome.org/Hiit/";
> +    changelog = "https://github.com/mfep/exercise-timer/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = lib.teams.gnome-circle.members;

lib.teams.gnome-circle is not in 24.11
