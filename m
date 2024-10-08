From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 08 Oct 2024 19:09:20 +0000
Message-ID: <347222.rc1792378836@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1792264482@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1792264482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1792378836
X-GitHub-Login: Zh40Le1ZOOB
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

At least 1 hour on my i5-12400 PC. I'm going to sleep, looking forward to your good news. awa
