From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sn-pro: 1.1.0 -> 1.2.0
Date: Tue, 17 Sep 2024 22:37:07 +0000
Message-ID: <342628.c2357051758@nixpkgs.nixlore.dev>
In-Reply-To: <342628@nixpkgs.nixlore.dev>
References: <342628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342628#issuecomment-2357051758
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay to me:

```
❯ eza --tree /nix/store/49l06gxax9sv538zz2h7iclgqgk3q5ya-sn-pro-1.2.0/
/nix/store/49l06gxax9sv538zz2h7iclgqgk3q5ya-sn-pro-1.2.0
└── share
   └── fonts
      ├── otf
      │  ├── SNPro-Black.otf
      │  ├── SNPro-BlackItalic.otf
      │  ├── SNPro-Bold.otf
      │  ├── SNPro-BoldItalic.otf
      │  ├── SNPro-Book.otf
      │  ├── SNPro-BookItalic.otf
      │  ├── SNPro-Heavy.otf
      │  ├── SNPro-HeavyItalic.otf
      │  ├── SNPro-Light.otf
      │  ├── SNPro-LightItalic.otf
      │  ├── SNPro-Medium.otf
      │  ├── SNPro-MediumItalic.otf
      │  ├── SNPro-Regular.otf
      │  ├── SNPro-RegularItalic.otf
      │  ├── SNPro-Semibold.otf
      │  ├── SNPro-SemiboldItalic.otf
      │  ├── SNPro-Thin.otf
      │  └── SNPro-ThinItalic.otf
      └── woff2
         ├── SNPro-Black.woff2
         ├── SNPro-BlackItalic.woff2
         ├── SNPro-Bold.woff2
         ├── SNPro-BoldItalic.woff2
         ├── SNPro-Book.woff2
         ├── SNPro-BookItalic.woff2
         ├── SNPro-Heavy.woff2
         ├── SNPro-HeavyItalic.woff2
         ├── SNPro-Light.woff2
         ├── SNPro-LightItalic.woff2
         ├── SNPro-Medium.woff2
         ├── SNPro-MediumItalic.woff2
         ├── SNPro-Regular.woff2
         ├── SNPro-RegularItalic.woff2
         ├── SNPro-Semibold.woff2
         ├── SNPro-SemiboldItalic.woff2
         ├── SNPro-Thin.woff2
         ├── SNPro-ThinItalic.woff2
         ├── SNPro-Variable.woff2
         ├── SNPro-VariableItalic.woff2
         └── SNPro-VariableRegular.woff2
```
