From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] httplib: 0.17.3 -> 0.18.0
Date: Mon, 23 Sep 2024 19:16:12 +0000
Message-ID: <343963.rc1771957325@nixpkgs.nixlore.dev>
In-Reply-To: <343963.patch.aede8e062ccc@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev> <343963.patch.aede8e062ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963#discussion_r1771957325
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    homepage = "https://github.com/yhirose/cpp-httplib";
> +    description = "C++ header-only HTTP/HTTPS server and client library";
> +    changelog = "https://github.com/yhirose/cpp-httplib/releases/tag/${finalAttrs.src.rev}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      AndersonTorres
> +      aidalgol
> +    ];

Could you please remove me from the maintainers list now that you're picking this up?
