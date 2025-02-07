From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt-cli: init at 0.3.2
Date: Fri, 07 Feb 2025 22:26:56 +0000
Message-ID: <379989.rc1947273954@nixpkgs.nixlore.dev>
In-Reply-To: <379989.patch.49e018f37847@nixpkgs.nixlore.dev>
References: <379989@nixpkgs.nixlore.dev> <379989.patch.49e018f37847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379989#discussion_r1947273954
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpt-cli/package.nix b/pkgs/by-name/gp/gpt-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "gpt-cli";
> +    rev = "08b535cb459f2f2269d8889de297f7f995d800f4";
> +    sha256 = "sha256-Zmqhdh+XMvJ3bhW+qkQOJT3nf+8luv7aJGW6xJSPuns=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Command-line interface for ChatGPT, Claude and Bard";
> +    homepage = "https://github.com/kharvd/gpt-cli";

add changelog and platforms
