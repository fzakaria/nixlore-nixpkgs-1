From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jd-diff-patch: modernize and update
Date: Sat, 19 Apr 2025 07:29:56 +0000
Message-ID: <396797.rc2051421048@nixpkgs.nixlore.dev>
In-Reply-To: <396797.rc2051346824@nixpkgs.nixlore.dev>
References: <396797@nixpkgs.nixlore.dev> <396797.rc2051346824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396797#discussion_r2051421048
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jd-diff-patch/package.nix b/pkgs/by-name/jd/jd-diff-patch/package.nix
> @@ -6,22 +6,24 @@
> [...]
> +  src =
> +    fetchFromGitHub {
> +      owner = "josephburnett";
> +      repo = "jd";
> +      rev = "v${finalAttrs.version}";
> +      sha256 = "sha256-sA3NzCl9dR6cZnZNFa7Sqb1KUPSWA1h8ReZqR+SRjgk";
> +    }
> +    + "/v2";

I focused so much on the Go part of the nixpkgs manual, that I didn't find this option. Thank you for the hint!
