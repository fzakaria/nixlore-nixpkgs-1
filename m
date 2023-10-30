From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddcutil: 1.4.2 -> 2.0.0
Date: Mon, 30 Oct 2023 00:59:58 +0000
Message-ID: <264189.c1784318788@nixpkgs.nixlore.dev>
In-Reply-To: <264189@nixpkgs.nixlore.dev>
References: <264189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264189#issuecomment-1784318788
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it:
```
dde-daemon> env GOPATH="/build/go/src/github.com/linuxdeepin/dde-daemon/gopath:/build/go::/nix/store/11jqy2jynmidfvil0wddzxp4xmj36zni-go-dbus-factory-1.10.23/share/gocode:/nix/store/8a2pg8830jz6yxifl0g3x148x6b
kcv3g-go-gir-generator-2.2.0/share/gocode:/nix/store/jvf8j99nmkmqw1k3x54idj034djz5mak-go-lib-5.8.27/share/gocode:/nix/store/vp418pv9jh3p09i31r09rrwwrhm8b3aj-dde-api-5.5.32/share/gocode" go build  -o out/bin/ba
cklight_helper  github.com/linuxdeepin/dde-daemon/bin/backlight_helper
dde-daemon> # github.com/linuxdeepin/go-gir/gobject-2.0
dde-daemon> fix_gobject.c: In function '_g_type_param_value_array':
dde-daemon> fix_gobject.c:74:13: warning: Deprecated pre-processor symbol
dde-daemon>    74 | GType _g_type_param_value_array()       { return G_TYPE_PARAM_VALUE_ARRAY; }
dde-daemon>       |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
dde-daemon> # github.com/linuxdeepin/dde-daemon/bin/backlight_helper/ddcci
dde-daemon> gopath/src/github.com/linuxdeepin/dde-daemon/bin/backlight_helper/ddcci/ddcci.go:103:33: could not determine kind of name for C.DDCA_MULTI_PART_TRIES
dde-daemon> gopath/src/github.com/linuxdeepin/dde-daemon/bin/backlight_helper/ddcci/ddcci.go:103:12: could not determine kind of name for C.ddca_set_max_tries
```

pinging @wineee.
