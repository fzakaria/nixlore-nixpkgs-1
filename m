From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Tue, 01 Oct 2024 16:54:03 +0000
Message-ID: <319403.rc1783197789@nixpkgs.nixlore.dev>
In-Reply-To: <319403.rc1781861459@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev> <319403.rc1781861459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#discussion_r1783197789
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-Gib5R7oleg+XXyu2V65EqrflQ1oiAR7a09a0MFhSITc=";
> +  };
> +
> +  patches = [
> +    # the package uses poetry for dependency management, but not package definition
> +    # this patch makes the package installable via poetry-core
> +    (replaceVars ./make-installable.patch {

Ah, right. Thank you.
