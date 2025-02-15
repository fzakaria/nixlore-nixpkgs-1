From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: add patch removing const statement
Date: Sat, 15 Feb 2025 05:09:30 +0000
Message-ID: <381493.rc1957037927@nixpkgs.nixlore.dev>
In-Reply-To: <381493.patch.ff7cb9af91be@nixpkgs.nixlore.dev>
References: <381493@nixpkgs.nixlore.dev> <381493.patch.ff7cb9af91be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381493#discussion_r1957037927
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olm/no-const.patch b/pkgs/by-name/ol/olm/no-const.patch
> @@ -0,0 +1,25 @@
> [...]
> +index e8f3596..ca55fe9 100644
> +--- a/include/olm/olm_export.h
> ++++ b/include/olm/olm_export.h
> +@@ -33,6 +33,7 @@
> + #  define OLM_DEPRECATED_NO_EXPORT OLM_NO_EXPORT OLM_DEPRECATED
> + #endif
> + 
> ++/* NOLINTNEXTLINE(readability-avoid-unconditional-preprocessor-if) */

Why was this line nescesarry?
