From: "kilimnik" <kilimnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-call: init at 0.5.16; lk-jwt-service: init at main
Date: Fri, 24 May 2024 10:33:01 +0000
Message-ID: <300966.rc1613260439@nixpkgs.nixlore.dev>
In-Reply-To: <300966.rc1611826580@nixpkgs.nixlore.dev>
References: <300966@nixpkgs.nixlore.dev> <300966.rc1611826580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300966#discussion_r1613260439
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-call/name.patch b/pkgs/by-name/el/element-call/name.patch
> @@ -0,0 +1,10 @@
> +diff --git a/package.json b/package.json
> +index e25221f2..5268d11a 100644
> +--- a/package.json
> ++++ b/package.json
> +@@ -1,4 +1,5 @@
> + {
> ++  "name": "element-call",

I opened a PR [here](https://github.com/element-hq/element-call/pull/2386)
