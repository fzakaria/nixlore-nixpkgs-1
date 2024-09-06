From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 12:12:50 +0000
Message-ID: <340059.rc1747022422@nixpkgs.nixlore.dev>
In-Reply-To: <340059.rc1746986833@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev> <340059.rc1746986833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#discussion_r1747022422
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
> @@ -1,9 +1,12 @@
>  {
>    lts ? false,
>    version,
> +  rev ? null,
> +  srcOverride ? null,

Oh cool I didn't know that one can reuse attributes directly in the function args attrset, I'll rewrite this like you did. 👍
