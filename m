From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-warp-time: init at 0.8.4
Date: Sat, 09 Nov 2024 16:26:11 +0000
Message-ID: <354046.rc1835444542@nixpkgs.nixlore.dev>
In-Reply-To: <354046.patch.91e4660ed8fc@nixpkgs.nixlore.dev>
References: <354046@nixpkgs.nixlore.dev> <354046.patch.91e4660ed8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354046#discussion_r1835444542
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-warp-time/package.nix b/pkgs/by-name/gi/git-warp-time/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  meta = {
> +    description = "Utility to reset filesystem timestamps based on Git history";
> +    longDescription = ''
> +      A CLI utility that resets the timestamps of files in a Git repository
> +      working directory to the exact timestamp of the last commit which
> +      modified each file.
> +    '';

Very cool! I'm surprised this is the 1st time I'm hearing of this project.
