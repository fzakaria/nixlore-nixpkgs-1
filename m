From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at 0.1.5
Date: Thu, 26 Jun 2025 12:59:34 +0000
Message-ID: <419945.rc2169015080@nixpkgs.nixlore.dev>
In-Reply-To: <419945.patch.483bcbc861f0@nixpkgs.nixlore.dev>
References: <419945@nixpkgs.nixlore.dev> <419945.patch.483bcbc861f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419945#discussion_r2169015080
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-yoUAOo8OwUWG0gyI5AdwfRFzSZvSCd3HYzzpJRvdbiM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gitMinimal

What is this used for?
