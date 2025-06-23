From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 23 Jun 2025 12:10:38 +0000
Message-ID: <419116.rc2161472172@nixpkgs.nixlore.dev>
In-Reply-To: <419116.patch.5bb23b5abbd6@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.patch.5bb23b5abbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2161472172
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -1,99 +1,106 @@
> [...]
> 
>    meta = {
> +    changelog = "https://github.com/renode/renode/blob/${version}/CHANGELOG.rst";
>      description = "Virtual development framework for complex embedded systems";
> +    downloadPage = "https://github.com/renode/renode";
>      homepage = "https://renode.io";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ otavio ];

This is a major change, so I'd like to wait a bit for @otavio to review.
