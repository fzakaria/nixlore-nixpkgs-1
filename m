From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Fri, 21 Feb 2025 02:54:04 +0000
Message-ID: <373930.rc1964702012@nixpkgs.nixlore.dev>
In-Reply-To: <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1964702012
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = git-conventional-commits;
> +      command = "git-conventional-commits --version";
> +    };

could this instead just be a versionCheckHook?
