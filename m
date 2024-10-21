From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyviz: init at 2.0.0a2
Date: Mon, 21 Oct 2024 11:18:03 +0000
Message-ID: <331290.c2426384931@nixpkgs.nixlore.dev>
In-Reply-To: <331290@nixpkgs.nixlore.dev>
References: <331290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331290#issuecomment-2426384931
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package does not build for me:
> 
> ```
> [        ] [+1354 ms] /nix/store/v1c3lns0bway88x1ysngcafdhzjl086z-pub-win32-5.4.0/lib/src/guid.dart:32:9: Error: Type 'UnmodifiableUint8ListView' not found.
> [        ] [   +1 ms]   final UnmodifiableUint8ListView bytes;
> [        ] [        ]         ^^^^^^^^^^^^^^^^^^^^^^^^^
> [        ] [+1606 ms] /nix/store/7ycxxa3birprz2vgslsbwwqy6k5bvlvc-flutter-sdk-flutter/lib/src/material/color_scheme.dart:1915:39: Error: Method not found: 'SchemeRainbow'.
> [        ] [        ]       DynamicSchemeVariant.rainbow => SchemeRainbow(sourceColorHct: sourceColor, isDark: isDark, contrastLevel: contrastLevel),
> [        ] [        ]                                       ^^^^^^^^^^^^^
> [        ] [        ] /nix/store/7ycxxa3birprz2vgslsbwwqy6k5bvlvc-flutter-sdk-flutter/lib/src/material/color_scheme.dart:1916:42: Error: Method not found: 'SchemeFruitSalad'.
> [        ] [        ]       DynamicSchemeVariant.fruitSalad => SchemeFruitSalad(sourceColorHct: sourceColor, isDark: isDark, contrastLevel: contrastLevel),
> [        ] [        ]                                          ^^^^^^^^^^^^^^^^
> [        ] [+2596 ms] /nix/store/v1c3lns0bway88x1ysngcafdhzjl086z-pub-win32-5.4.0/lib/src/guid.dart:32:9: Error: 'UnmodifiableUint8ListView' isn't a type.
> [        ] [        ]   final UnmodifiableUint8ListView bytes;
> [        ] [        ]         ^^^^^^^^^^^^^^^^^^^^^^^^^
> [        ] [        ] /nix/store/v1c3lns0bway88x1ysngcafdhzjl086z-pub-win32-5.4.0/lib/src/guid.dart:52:17: Error: Method not found: 'UnmodifiableUint8ListView'.
> [        ] [        ]     return Guid(UnmodifiableUint8ListView(guid));
> [        ] [        ]                 ^^^^^^^^^^^^^^^^^^^^^^^^^
> [        ] [        ] /nix/store/v1c3lns0bway88x1ysngcafdhzjl086z-pub-win32-5.4.0/lib/src/guid.dart:56:31: Error: Method not found: 'UnmodifiableUint8ListView'.
> [        ] [        ]   factory Guid.zero() => Guid(UnmodifiableUint8ListView(Uint8List(16)));
> [        ] [        ]                               ^^^^^^^^^^^^^^^^^^^^^^^^^
> [        ] [        ] /nix/store/v1c3lns0bway88x1ysngcafdhzjl086z-pub-win32-5.4.0/lib/src/guid.dart:100:17: Error: Method not found: 'UnmodifiableUint8ListView'.
> [        ] [        ]     return Guid(UnmodifiableUint8ListView(Uint8List.fromList(guidAsBytes)));
> ```

flutter323 works for me.
need the package author  to upgrade the deps.
