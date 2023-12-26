From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init redistimeseries at 1.10.10 and add redisModules
Date: Tue, 26 Dec 2023 17:05:39 +0000
Message-ID: <276096.rc1436541564@nixpkgs.nixlore.dev>
In-Reply-To: <276096.rc1436532584@nixpkgs.nixlore.dev>
References: <276096@nixpkgs.nixlore.dev> <276096.rc1436532584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276096#discussion_r1436541564
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1019,6 +1019,11 @@ in mkLicense lset) ({
>      url = "https://qwt.sourceforge.io/qwtlicense.html";
>    };
>  
> +  rsal2 = {
> +    fullName = "Redis Source Available License 2.0";
> +    url = "https://redis.com/legal/rsalv2-agreement";

"Free" here does not mean "gratis".  It's used in the sense of [Free Software](https://en.wikipedia.org/wiki/Free_software), which has a quite specific meaning to regarding what freedoms need to be provided to users for the term to apply, and one of those is the freedom to use the program for any purpose, including direct commercialization.

If you look through the rest of the licenses marked as not free in the list, you'll see that very few of them are about software that has a licensing fee attached, but that they all have conditions that restrict users' freedom to the point that they don't count as free software.
