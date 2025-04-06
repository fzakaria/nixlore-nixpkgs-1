From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 21:00:43 +0000
Message-ID: <395906.rc2030270412@nixpkgs.nixlore.dev>
In-Reply-To: <395906.patch.89933df82694@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.patch.89933df82694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030270412
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -1,80 +1,93 @@
> [...]
>    patches = [
>      ./fix-shell-path.patch
>      ./remove-bash-test.patch
>    ];
>  
>    prePatch = ''
> -    # Remove some tests that can't work during a nix build
> +    # Remove some tests that can't work during a nix build.

```suggestion
    # Remove some tests that can't work during a nix build
```
