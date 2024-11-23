From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stl-to-obj: init at 0.3
Date: Sat, 23 Nov 2024 16:18:18 +0000
Message-ID: <355988.rc1855220083@nixpkgs.nixlore.dev>
In-Reply-To: <355988.rc1855204258@nixpkgs.nixlore.dev>
References: <355988@nixpkgs.nixlore.dev> <355988.rc1855204258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355988#discussion_r1855220083
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-to-obj/package.nix b/pkgs/by-name/st/stl-to-obj/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Neizvestnyj";
> +    repo = "stl-to-obj";
> +    rev = finalAttrs.version;
> +    hash = "sha256-+R7rNpMxKFC7sLYQXZX3Ikb5MqNd57r1M8gma73kCcg=";
> +  };
> +
> +  patches = [

I did replace those with simple bash things, if this is OK for you
