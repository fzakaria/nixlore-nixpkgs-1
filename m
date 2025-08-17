From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tabby-terminal: init at 1.0.233
Date: Sun, 17 Aug 2025 04:01:33 +0000
Message-ID: <425256.rc2280711998@nixpkgs.nixlore.dev>
In-Reply-To: <425256.rc2250124466@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev> <425256.rc2250124466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256#discussion_r2280711998
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,232 @@
> [...]
> +  fullVersion = "1.0.223-unstable-2025-05-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "Eugeny";
> +    repo = "tabby";
> +    rev = "406e9e1";
> +    hash = "sha256-IMrRak6u7LRcvp2Ve2AOreNDPJM0kofMp53sKaobqO4=";
> +    leaveDotGit = true;

Tabby's build command assumes its in a git repo and runs a few git commands and this was the cleanest solution I found to circumvent that. What exactly do you mean by "cleaning up" the .git folder in postBuild?
