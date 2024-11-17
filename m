From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hermit-fb: init at 0-unstable-2024-05-01
Date: Sun, 17 Nov 2024 17:41:26 +0000
Message-ID: <265212.rc1845547141@nixpkgs.nixlore.dev>
In-Reply-To: <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
References: <265212@nixpkgs.nixlore.dev> <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265212#discussion_r1845547141
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hermit-fb/package.nix b/pkgs/by-name/he/hermit-fb/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "facebookexperimental";
> +    repo = "hermit";
> +    rev = "5ebb3fa4f54d9b09c877bd8e63bd169b2431b889";
> +    hash = "sha256-uzOczLGGSaAILwaDh0WKgs/JeMo3B6tOkNhEIhtBORQ=";
> +  };
> +
> +  cargoLock = {

Now that #349360 is available, there is no need to copy the lockfile here.
