From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wrapGAppsHook3: rename from wrapGAppsHook
Date: Fri, 26 Apr 2024 23:21:28 +0000
Message-ID: <307077.c2080227450@nixpkgs.nixlore.dev>
In-Reply-To: <307077@nixpkgs.nixlore.dev>
References: <307077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307077#issuecomment-2080227450
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `xflux-gui`, not sure what the rest of the rebuilds are about, though:

```
x86_64-linux	nixos-install-tools
x86_64-linux	plasma5Packages.kde-gtk-config
aarch64-linux	kdePackages.kde-gtk-config
aarch64-linux	nixos-install-tools
aarch64-linux	plasma5Packages.kde-gtk-config
x86_64-linux	tests.nixos-functions.nixos-test
aarch64-linux	libsForQt5.kde-gtk-config
x86_64-linux	wrapGAppsHook3
x86_64-linux	kdePackages.kde-gtk-config
x86_64-linux	libsForQt5.kde-gtk-config
```

**Edit:** It was sway NixOS option rebuilding manual and a patch change.
