From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 03:14:16 +0000
Message-ID: <348184.rc1797977378@nixpkgs.nixlore.dev>
In-Reply-To: <348184.rc1797967074@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.rc1797967074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1797977378
X-GitHub-Login: zimward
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

> Also for context the original creator of the script put that in their disclaimer so I figured it would be best I put it in the long description, should it stay then?

oh i didn't see that change, seems good to have there.

> I was sloppy and lost that commit somehow, sorry

git is not known to be user friendly, so shit happens.
