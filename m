From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 27 Aug 2025 03:21:30 +0000
Message-ID: <306767.rc2302739434@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc2302726559@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc2302726559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2302739434
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fgsfdsfgs";
> +    repo = "perfect_dark";
> +    rev = "bb4fcffeb5dc382fce4c609897a2e82590d7d709";
> +    hash = "sha256-XLmAjwEzz4fPpHuk3IBmhhDfiuudwMTnYgVe6Wcfdsg=";
> +  };
> +
> +  buildInputs = [

For some reason `nixpkgs-hammer` isn't working. Still, this really isn't enforced in Nixpkgs. I've changed some of the orders manually.
