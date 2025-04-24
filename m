From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshieldv3: init at 0.2.2
Date: Thu, 24 Apr 2025 13:34:41 +0000
Message-ID: <401312.rc2058466231@nixpkgs.nixlore.dev>
In-Reply-To: <401312.rc2058167403@nixpkgs.nixlore.dev>
References: <401312@nixpkgs.nixlore.dev> <401312.rc2058167403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401312#discussion_r2058466231
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unshieldv3/package.nix b/pkgs/by-name/un/unshieldv3/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "sha256-InyWlSJ0u2PqeATb+pd6ELl3x9mhkmD/6gwiUFVc4ZA=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/wfr/unshieldv3/commit/99a5cf5e04e67f37a58620343079b6c6a97e4eb3.patch";
> +      hash = "sha256-yElDUxAchMLY784u4i7++YQvUlMGyDfhwCAi6PzExrI=";
> +    })

Oops, yep, that's a good idea. Added a comment.
