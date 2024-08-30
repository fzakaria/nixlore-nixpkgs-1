From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Fri, 30 Aug 2024 07:31:44 +0000
Message-ID: <331384.rc1738110734@nixpkgs.nixlore.dev>
In-Reply-To: <331384.rc1730193806@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.rc1730193806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1738110734
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1161,6 +1164,37 @@ rec {
>      ```
>      :::
>  
> +    :::{#map-attrs-recursive-example-list .example}
> +    # Map over leaf attributes with lists

:facepalm:
