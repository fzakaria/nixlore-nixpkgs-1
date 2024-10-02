From: "RubikCubed" <RubikCubed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cables: init at 0.3.2
Date: Wed, 02 Oct 2024 10:14:21 +0000
Message-ID: <345452.rc1784252588@nixpkgs.nixlore.dev>
In-Reply-To: <345452.rc1781749361@nixpkgs.nixlore.dev>
References: <345452@nixpkgs.nixlore.dev> <345452.rc1781749361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345452#discussion_r1784252588
X-GitHub-Login: RubikCubed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Standalone version of cables, a tool for creating beautiful interactive content.";
> +    homepage = "https://cables.gl/standalone";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rubikcubed ];
> +    platforms = [ "x86_64-linux" ];

@h7x4 just to confirm, even if the package doesn't run outside linux, we still list them all in platforms if the software/website says it supports other platforms?
