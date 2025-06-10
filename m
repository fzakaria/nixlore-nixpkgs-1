From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 20:58:47 +0000
Message-ID: <415666.c2960566364@nixpkgs.nixlore.dev>
In-Reply-To: <415666@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#issuecomment-2960566364
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rest of the search results are actually false positives as you suspected.

https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/by-name/fr/freeswitch/package.nix#L79
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/by-name/fr/freeswitch/package.nix#L80
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/by-name/fr/freeswitch/package.nix#L81
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/by-name/fr/freeswitch/package.nix#L82
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/by-name/fr/freeswitch/package.nix#L83
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/by-name/js/json2cdn/package.nix#L47
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/by-name/ve/vengi-tools/package.nix#L115
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/libraries/kde-frameworks/default.nix#L184
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/libraries/qt-5/5.15/default.nix#L312
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/libraries/qt-6/default.nix#L132
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84142
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84144
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84149
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84150
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84153
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84165
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84167
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84172
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84173
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/lisp-modules/imported.nix#L84176
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L69
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L70
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L71
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L72
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L73
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L74
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L75
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L76
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L77
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/development/python-modules/xsdata/default.nix#L78
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/pkgs-lib/default.nix#L8
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/pkgs-lib/formats/java-properties/test/default.nix#L11
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/pkgs-lib/formats/java-properties/test/default.nix#L58
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/pkgs-lib/tests/default.nix#L24
https://github.com/NixOS/nixpkgs/blob/b4e0b181cfad3a67592e0818106dc319be2cc363/pkgs/shells/nushell/plugins/default.nix#L13
