From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 08 Oct 2024 20:15:19 +0000
Message-ID: <347222.rc1792449334@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1792264482@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1792264482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1792449334
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,396 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "zen-browser";
> +    repo = "desktop";
> +    rev = version;
> +    leaveDotGit = true;
> +    fetchSubmodules = true;
> +    hash = "sha256-PMafouipLdd7fYVPUEoZsJxH+XJLt+BhsLW0aQL394Y=";

It built for me. My only concern with this workaround is the commit hash won't be correct. However, I do have an idea of how to resolve that. As long as it builds with this change though then we achieved our goal of a reproducible and working package for zen-browser :)
