From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-call: init at 0.5.16; lk-jwt-service: init at main
Date: Thu, 23 May 2024 14:41:01 +0000
Message-ID: <300966.rc1611826580@nixpkgs.nixlore.dev>
In-Reply-To: <300966.patch.200a4b3a10c4@nixpkgs.nixlore.dev>
References: <300966@nixpkgs.nixlore.dev> <300966.patch.200a4b3a10c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300966#discussion_r1611826580
X-GitHub-Login: SuperSandro2000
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

Please try to upstream this diff
