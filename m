From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.totalsegmentator: init at 2.5.0
Date: Sat, 09 Aug 2025 19:27:44 +0000
Message-ID: <409156.rc2264937079@nixpkgs.nixlore.dev>
In-Reply-To: <409156.rc2264614117@nixpkgs.nixlore.dev>
References: <409156@nixpkgs.nixlore.dev> <409156.rc2264614117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409156#discussion_r2264937079
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/batchgeneratorsv2/default.nix b/pkgs/development/python-modules/batchgeneratorsv2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "batchgeneratorsv2"
> +  ];
> +
> +  meta = {
> +    description = "";

Fixed, sorry about that.
