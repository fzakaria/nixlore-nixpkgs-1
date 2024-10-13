From: "WGrav01" <WGrav01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 03:17:18 +0000
Message-ID: <348184.rc1797978921@nixpkgs.nixlore.dev>
In-Reply-To: <348184.rc1797967074@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.rc1797967074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1797978921
X-GitHub-Login: WGrav01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-blame-someone-else/package.nix b/pkgs/by-name/gi/git-blame-someone-else/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      A simple script to spoof a git commit as someone else. Created as a joke, not recommended for production use.
> +    '';
> +    homepage = "https://github.com/jayphelps/git-blame-someone-else";
> +    license = licenses.mit;
> +    maintainers = ["https://github.com/WGrav01"];
> +    mainProgram = "git-blame-someone-else";
> +    platforms = platforms.all;
> +  };

Pulling over ssh was hanging so i ran `git push -f` out of impatience. I'm going to bed but the nixfmt test is failing despite my running nixfmt on it and finding nothing in the git diff, any ideas on what's happening there?
