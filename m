From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomacs-qt6: init (master + plugins)
Date: Tue, 26 Nov 2024 21:08:44 +0000
Message-ID: <359160.rc1859226085@nixpkgs.nixlore.dev>
In-Reply-To: <359160.patch.cf887a6a6373@nixpkgs.nixlore.dev>
References: <359160@nixpkgs.nixlore.dev> <359160.patch.cf887a6a6373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359160#discussion_r1859226085
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomacs-qt6/package.nix b/pkgs/by-name/no/nomacs-qt6/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      images are displayed whose filenames have a certain string or match a
> +      regular expression. Activating the cache allows for instantly switching
> +      between images.
> +    '';
> +    changelog = "https://github.com/nomacs/nomacs/releases/tag/${finalAttrs.src.rev}";
> +    license = with lib.licenses; [gpl3Plus];
> +    mainProgram = "nomacs";
> +    maintainers = with lib.maintainers; [mindavi];

I'm okay with helping, but consider adding yourself, too.
