From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsky-cli: init at 0.0.73
Date: Sat, 15 Mar 2025 19:22:35 +0000
Message-ID: <390182.rc1997244716@nixpkgs.nixlore.dev>
In-Reply-To: <390182.rc1997238578@nixpkgs.nixlore.dev>
References: <390182@nixpkgs.nixlore.dev> <390182.rc1997238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390182#discussion_r1997244716
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsky-cli/package.nix b/pkgs/by-name/bs/bsky-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    libpcap
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

You also need to add `doInstallCheck = true;`
