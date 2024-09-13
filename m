From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Fri, 13 Sep 2024 02:56:27 +0000
Message-ID: <337781.rc1758102063@nixpkgs.nixlore.dev>
In-Reply-To: <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev> <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#discussion_r1758102063
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +      "signpost-0.1.0" = "sha256-xRVXwW3Gynace9Yk5r1q7xA60yy6xhC5wLAyMJ6rPRs=";
> +      "webxr-0.0.1" = "sha256-HZ8oWm5BaBLBXo4dS2CbWjpExry7dzeB2ddRLh7+98w=";
> +      "naga-22.0.0" = "sha256-Xi2lWZCv4V2mUbQmwV1aw3pcvIIcyltKvv/C+LVqqDI=";
> +      "raqote-0.8.5" = "sha256-WLsz5q08VNmYBxUhQ0hOn0K0RVFnnjaWF/MuQGkO/Rg=";
> +    };
> +  };
> +
> +  RUSTC_BOOTSTRAP = true;

The project uses stable rust
