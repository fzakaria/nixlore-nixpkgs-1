From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Tue, 23 Apr 2024 07:58:50 +0000
Message-ID: <303872.rc1575817792@nixpkgs.nixlore.dev>
In-Reply-To: <303872.rc1575447396@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.rc1575447396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1575817792
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch b/pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch
> @@ -0,0 +1,12 @@
> [...]
> +index c952008..f4afb47 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -181,6 +181,7 @@ ENDIF()
> + 
> + SET(USE_QT_LIBRARIES
> +     Core Gui Widgets LinguistTools Network Test
> ++    ${WEBKIT_NAME} ${WEBKIT_WIDGETS_NAME}

A PR does not have to be merged to be `fetchpatch`'d from nixpkgs (this is common and is a way I deal with unresponsive upstreams)

If y'all aren't comfy opening a PR, I can open one myself
