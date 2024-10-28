From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Mon, 28 Oct 2024 07:27:26 +0000
Message-ID: <348756.rc1818494949@nixpkgs.nixlore.dev>
In-Reply-To: <348756.rc1818428371@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.rc1818428371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1818494949
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "ObjFW";
> +    repo = "ObjFW";
> +    rev = "refs/tags/1.1.7-release";
> +    hash = "sha256-0ylG/2ZSO3b8zdh6W9QJH5OJW9V344CCik1DduV5mhI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    clang

Ah, thanks, I didn't realise that. Should I open a new PR for this? or should I do that in a future PR when I version bump?
