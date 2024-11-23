From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stl-to-obj: init at 0.3
Date: Sat, 23 Nov 2024 14:33:08 +0000
Message-ID: <355988.rc1855204258@nixpkgs.nixlore.dev>
In-Reply-To: <355988.patch.27f4a1265a66@nixpkgs.nixlore.dev>
References: <355988@nixpkgs.nixlore.dev> <355988.patch.27f4a1265a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355988#discussion_r1855204258
X-GitHub-Login: FliegendeWurst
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

Since these patches point to commits not yet included in the upstream repo, I think it would be better to include them in nixpkgs (they may disappear if you force-push to the PR branches)
