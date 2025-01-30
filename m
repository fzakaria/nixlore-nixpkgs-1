From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mozillavpn:_2.24.3_=E2=86=92_2.25.0?=
Date: Thu, 30 Jan 2025 22:08:46 +0000
Message-ID: <378130.rc1936359921@nixpkgs.nixlore.dev>
In-Reply-To: <378130.patch.4ad070a2d085@nixpkgs.nixlore.dev>
References: <378130@nixpkgs.nixlore.dev> <378130.patch.4ad070a2d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378130#discussion_r1936359921
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
> @@ -23,27 +22,15 @@
> [...]
> -    # Re:#9966 Fix Crash in MZFlickable
> -    (fetchpatch {
> -      url = "https://github.com/mozilla-mobile/mozilla-vpn-client/pull/9984/commits/485a2ad8feab6b1dee7c672ce03736d819fd9d37.patch";
> -      includes = [ "nebula/ui/components/MZFlickable.qml" ];
> -      hash = "sha256-fnOXBTsuQC3kqAvHgoJ7rRGX5ra0R/MO8M9Ysys/l7Q=";
> -    })
> -  ];
> +  patches = [ ];

```suggestion
```

If there are no patches, we should avoid adding a `patches` attribute.
