From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Mon, 16 Sep 2024 20:39:14 +0000
Message-ID: <337451.rc1761934857@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1757688745@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1757688745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1761934857
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "jatcwang";
> +    repo = "instant-scala";
> +    rev = "/refs/tags/v${finalAttrs.version}";
> +    sha256 = "jqSvKTL8NzqjwqDj/+55YWecx2bnzuArP8RdfH5q/1U=";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    bash

I see I didn't know that. Removed
