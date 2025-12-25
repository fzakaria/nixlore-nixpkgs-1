From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Thu, 25 Dec 2025 16:26:51 +0000
Message-ID: <361701.rc2647151089@nixpkgs.nixlore.dev>
In-Reply-To: <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2647151089
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  tesseract,
> +  freetype,
> +  testers,
> +  audiveris,
> +}:
> +let
> +  # Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.
> +  gradle = gradle_8;

We could upgrade to gradle 9 here, as of version 5.7:
https://github.com/Audiveris/audiveris/blob/9b017ff6e16c6da889b4d88718ca0458c9e57d4e/docs/_pages/reference/updates.md?plain=1#L57-L73

Once this package is accepted, I'll work on an update script to make this more automatic.
