From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 12:32:29 +0000
Message-ID: <406106.rc2083512130@nixpkgs.nixlore.dev>
In-Reply-To: <406106.patch.25e32a44f52e@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.patch.25e32a44f52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2083512130
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "wb2osz";
> +      repo = "direwolf";
> +      rev = "486b3cf1f685502af7dc87b0f9c9cead6800d47b";
> +      hash = "sha256-VFBkOWHGZP7GjekHL3GY3BGkVXQbtyD1YPmu0xaQ1ME=";
> +    };
> +
> +    postPatch =

This seems identical to the main package, so it can be omitted as it's not actually being overridden.

I've only glanced at it; sorry if it's actually different! (if it is, you can still maybe reuse some parts of it by calling for `oldAttrs.postPatch`.
