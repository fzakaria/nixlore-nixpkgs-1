From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newcomputermodern: init at 5.1
Date: Wed, 10 Jan 2024 15:50:28 +0000
Message-ID: <280060.rc1447577109@nixpkgs.nixlore.dev>
In-Reply-To: <280060.patch.dc28dea4a10e@nixpkgs.nixlore.dev>
References: <280060@nixpkgs.nixlore.dev> <280060.patch.dc28dea4a10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280060#discussion_r1447577109
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newcomputermodern/package.nix b/pkgs/by-name/ne/newcomputermodern/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Computer Modern fonts including matching non-latin alphabets";
> +    homepage = "https://ctan.org/pkg/newcomputermodern";
> +    # "The GUST Font License (GFL), which is a free license, legally
> +    # equivalent to the LaTeX Project Public # License (LPPL), version 1.3c or

Extra hash mark in this comment.
