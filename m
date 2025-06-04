From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Wed, 04 Jun 2025 01:01:17 +0000
Message-ID: <413480.rc2125215104@nixpkgs.nixlore.dev>
In-Reply-To: <413480.rc2125206631@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev> <413480.rc2125206631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#discussion_r2125215104
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "boring";
> +  version = "0.11.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "alebeck";
> +    repo = "boring";
> +    tag = finalAttrs.version;
> +    hash = "sha256-A9ps85vQQPibLuYMmVcPdRzA25+V1XZnX2qiqGTaPyc=";

Oh oops, forgot to update the hash lol
