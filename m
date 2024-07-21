From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pslib: 0.4.6 -> 0.4.8
Date: Sun, 21 Jul 2024 17:08:58 +0000
Message-ID: <328895.r2190371172@nixpkgs.nixlore.dev>
In-Reply-To: <328895@nixpkgs.nixlore.dev>
References: <328895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328895#pullrequestreview-2190371172
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Gnu data language works.

```console
$ nix run github:r-ryantm/nixpkgs/3892e83f95a61e3da7e264ad69c3795ec7a44b5f#gnudatalanguage
  GDL - GNU Data Language, Version 1.0.1
- For basic information type HELP,/INFO
- Default library routine search path used (GDL_PATH/IDL_PATH env. var. not set): /nix/store/gq4nm5yhlx39jwf6jihg1dg688qrk1ln-gnudatalanguage-1.0.1/share/gnudatalanguage/lib
- Using WxWidgets as graphics library (windows and widgets).
- No startup file read (GDL_STARTUP/IDL_STARTUP env. var. not set). 
- Please report bugs, feature or help requests and patches at: https://github.com/gnudatalanguage/gdl

GDL> PLOT, [0, 1], [1, 0]
GDL>
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
