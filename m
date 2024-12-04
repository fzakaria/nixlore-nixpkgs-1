From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmitool: fix hash
Date: Wed, 04 Dec 2024 05:14:19 +0000
Message-ID: <361541.rc1868729896@nixpkgs.nixlore.dev>
In-Reply-To: <361541.rc1868642203@nixpkgs.nixlore.dev>
References: <361541@nixpkgs.nixlore.dev> <361541.rc1868642203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361541#discussion_r1868729896
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipmitool/package.nix b/pkgs/by-name/ip/ipmitool/package.nix
> @@ -4,7 +4,7 @@ let
>  
>    iana-enterprise-numbers = fetchurl {
>      url = "https://web.archive.org/web/20230312103209id_/https://www.iana.org/assignments/enterprise-numbers.txt";

> (How is webarchive changing hash...?)

I don't know either :c it did though, how do we investigate?
