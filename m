From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Thu, 21 Nov 2024 19:06:22 +0000
Message-ID: <338281.rc1852703551@nixpkgs.nixlore.dev>
In-Reply-To: <338281.rc1852681281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.rc1852681281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1852703551
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +buildGoModule rec {
> +  pname = "nesting";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "gitlab-org/fleeting";

Seeing both in Nixpkgs as well: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+fetchFromGitLab+owner+language%3ANix&type=code
