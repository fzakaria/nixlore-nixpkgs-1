From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init redistimeseries at 1.10.10 and add redisModules
Date: Tue, 26 Dec 2023 16:46:27 +0000
Message-ID: <276096.rc1436534729@nixpkgs.nixlore.dev>
In-Reply-To: <276096.rc1436532584@nixpkgs.nixlore.dev>
References: <276096@nixpkgs.nixlore.dev> <276096.rc1436532584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276096#discussion_r1436534729
X-GitHub-Login: de11n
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

How are you arriving at this suggestion? It was not obvious to me that this is "unfree." Anyone can use this software without paying. They merely cannot commercialize it directly.
