From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init at 7.6.25.4122001
Date: Fri, 03 Jan 2025 04:20:56 +0000
Message-ID: <365333.rc1901455676@nixpkgs.nixlore.dev>
In-Reply-To: <365333.patch.90e9be373986@nixpkgs.nixlore.dev>
References: <365333@nixpkgs.nixlore.dev> <365333.patch.90e9be373986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365333#discussion_r1901455676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +    cp -r opt/apps/com.alibabainc.dingtalk/files/*-Release.* $out/dingtalk
> +    rm -f $out/dingtalk/{*.a,*.la,*.prl,dingtalk_crash_report,dingtalk_updater,libapr*,libcurl.so.*}
> +    rm -f $out/dingtalk/{libdouble-conversion.so.*,libEGL*,libfontconfig*,libfreetype*,libfribidi*,libgbm.*,libgdk*,libGLES*}
> +    rm -f $out/dingtalk/{libgtk*,libgtk-x11-2.0.so.*,libharfbuzz*,libicu*,libidn2*,libjpeg*,libm.so.*,libnghttp2*}
> +    rm -f $out/dingtalk/{libpango-1.0.*,libpangocairo-1.0.*,libpangoft2-1.0.*,libpcre2*,libpng*,libpsl*,libQt5*,libssh2*}
> +    rm -f $out/dingtalk/{libstdc++.so.6,libstdc++*,libunistring*,libvk*,libvulkan*,libxcb*,libz*}
> +    rm -rf $out/dingtalk/{engines-1_1,imageformats,platform*,swiftshader,xcbglintegrations}
> +    rm -rf $out/dingtalk/Resources/{i18n/tool/*.exe,qss/mac,web_content/NativeWebContent_*.zip}

How to we want to maintain this list of many things?
