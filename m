From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolhive: init at 0.0.47
Date: Fri, 15 Aug 2025 15:50:19 +0000
Message-ID: <420384.rc2279353960@nixpkgs.nixlore.dev>
In-Reply-To: <420384.rc2236729149@nixpkgs.nixlore.dev>
References: <420384@nixpkgs.nixlore.dev> <420384.rc2236729149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420384#discussion_r2279353960
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildGo124Module,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  testers,
> +  toolhive,
> +}:
> +
> +buildGo124Module (finalAttrs: {

Never mind, I forgot to import it :)
