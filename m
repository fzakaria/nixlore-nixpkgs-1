From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add gapps hook to fix crashing when opening file picker
Date: Tue, 09 Jul 2024 04:17:13 +0000
Message-ID: <324909.r2164937388@nixpkgs.nixlore.dev>
In-Reply-To: <324909@nixpkgs.nixlore.dev>
References: <324909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324909#pullrequestreview-2164937388
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/j5zmc0lsyi25nz93753ccira5p3jyqzk-rpcs3-0.0.32-16614-5b973448b/bin/.rpcs3-wrapped' \
    --inherit-argv0 \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/vzhlcx5vzicjkbb9i37ryslaa6s3gb57-qtbase-6.7.1/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/rqc91nln73pkmp4n6awx5pfhvv2kmla1-qtdeclarative-6.7.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/rqc91nln73pkmp4n6awx5pfhvv2kmla1-qtdeclarative-6.7.1/lib/qt-6/qml' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/nbgb7ycijaajlmyvy6767y368zwjz1zf-qtsvg-6.7.1/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/2p6m5skyng4sj7d68xi7jsax0z0yhdb9-qtquick3d-6.7.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/2p6m5skyng4sj7d68xi7jsax0z0yhdb9-qtquick3d-6.7.1/lib/qt-6/qml' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/izy1373wkjv33rqfbm3mdfbyp7kq9s31-qtmultimedia-6.7.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/izy1373wkjv33rqfbm3mdfbyp7kq9s31-qtmultimedia-6.7.1/lib/qt-6/qml' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/i0qhr9k55ppczqxkzdjmkdqybw4m1pyf-qtwayland-6.7.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/i0qhr9k55ppczqxkzdjmkdqybw4m1pyf-qtwayland-6.7.1/lib/qt-6/qml' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/j5zmc0lsyi25nz93753ccira5p3jyqzk-rpcs3-0.0.32-16614-5b973448b/share' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/46cgzg2dq0qk3x4w59anz7c54sschn7v-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/46cgzg2dq0qk3x4w59anz7c54sschn7v-dconf-0.40.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/rc237l683018a3xja66d0qdpdkaxyj2i-librsvg-2.58.1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/9l7yvc191515mj8fsvy3ngwf9mrrzv8h-gsettings-desktop-schemas-46.0/share/gsettings-schemas/gsettings-desktop-schemas-46.0:/nix/store/6ivp7s6qwf02d3siggfjrh3ayf2y056v-gtk+3-3.24.42/share/gsettings-schemas/gtk+3-3.24.42' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/j5zmc0lsyi25nz93753ccira5p3jyqzk-rpcs3-0.0.32-16614-5b973448b/share' \
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/pavjqw0rv09137wfr2wvysz82kx4bfbv-gstreamer-1.24.3/lib/gstreamer-1.0:/nix/store/d9dknkrlg2gxrhw4gxksx9vp8hj2a6d5-gst-plugins-base-1.24.3/lib/gstreamer-1.0:/nix/store/n7lsmyxp3kx6yddybg3wa9sijnj5sxxf-gst-plugins-good-1.24.3/lib/gstreamer-1.0:/nix/store/082pbwhk72jydiz70w7bgzmi7kavd1ci-gst-libav-1.24.3/lib/gstreamer-1.0:/nix/store/gy3xpj1zpgdd9367vszm2gpigd5h3kja-gstreamer-vaapi-1.24.3/lib/gstreamer-1.0'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```

Looks enough

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>
