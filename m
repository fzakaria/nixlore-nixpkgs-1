From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: init at 0.2.0
Date: Tue, 01 Jul 2025 14:13:22 +0000
Message-ID: <421426.rc2177716237@nixpkgs.nixlore.dev>
In-Reply-To: <421426.rc2177001107@nixpkgs.nixlore.dev>
References: <421426@nixpkgs.nixlore.dev> <421426.rc2177001107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421426#discussion_r2177716237
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "jdd";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mahyarmirrashed";
> +    repo = "jdd";
> +    rev = "574230cf6f0f35eac4bf3704a86d41a631e0a1b4";

You're right, fixed!
