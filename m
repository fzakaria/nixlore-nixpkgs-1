From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosuspend: 7.2.0 -> 8.0.0
Date: Tue, 29 Jul 2025 20:47:56 +0000
Message-ID: <419397.rc2240987104@nixpkgs.nixlore.dev>
In-Reply-To: <419397.patch.bb83bfde3247@nixpkgs.nixlore.dev>
References: <419397@nixpkgs.nixlore.dev> <419397.patch.bb83bfde3247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419397#discussion_r2240987104
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
> @@ -32,9 +32,9 @@ python3.pkgs.buildPythonApplication rec {
>      portalocker
>      psutil
>      python-dateutil
> -    pytz
>      requests
>      requests-file
> +    tzdata

Note for reviewers: remove pytz, require tzdata

See https://github.com/languitar/autosuspend/releases/tag/v8.0.0
