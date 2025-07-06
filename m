From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.certifi: 2025.4.26 -> 2025.6.15
Date: Sun, 06 Jul 2025 22:17:11 +0000
Message-ID: <420216.rc2188669642@nixpkgs.nixlore.dev>
In-Reply-To: <420216.patch.c68826c51ee6@nixpkgs.nixlore.dev>
References: <420216@nixpkgs.nixlore.dev> <420216.patch.c68826c51ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420216#discussion_r2188669642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/env.patch b/pkgs/development/python-modules/certifi/env.patch
> @@ -51,37 +51,3 @@ index 91f538b..1110ce0 100644
>   
>       def where() -> str:
>           # This is slightly terrible, but we want to delay extracting the
> -@@ -80,7 +92,9 @@ elif sys.version_info >= (3, 7):

https://github.com/certifi/python-certifi/commit/d7c816cbc9cf621b3ddc8cd7fa7eda3f36982620 we no longer need that
