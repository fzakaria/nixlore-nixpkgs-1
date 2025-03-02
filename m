From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recaf: init at 4.0-unstable-2024-12-11
Date: Sun, 02 Mar 2025 14:21:59 +0000
Message-ID: <350589.rc1976640033@nixpkgs.nixlore.dev>
In-Reply-To: <350589.patch.5e34a41d85da@nixpkgs.nixlore.dev>
References: <350589@nixpkgs.nixlore.dev> <350589.patch.5e34a41d85da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350589#discussion_r1976640033
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Col-E";
> +    repo = "Recaf";
> +    rev = "483b8004251e5c654090d2315af30913d724a083";
> +    hash = "sha256-OKz9KSl1g0ddLm38f6E6Ee9X0Q53hngPZPFDtramunQ=";
> +    #Required for build info
> +    leaveDotGit = true;

```suggestion
```
This needs to be patched out of the gradle scripts.
The hash is not reproducible.
