From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Wed, 08 Jan 2025 00:00:59 +0000
Message-ID: <366956.c2576448771@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#issuecomment-2576448771
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you show me the actual executable file is in the derivation output? With the path, I will be able to suggest how to modify the `installPhase` and provide `$out/bin/thorium`.

Directory structure of the output:
```shell
./result/
└── Applications/
    └── Thorium.app/ # MacOS application
        └── Contents/
            ├── Frameworks/
            ├── Info.plist
            ├── MacOS/
            │   └── Thorium # This is the executable
            ├── PkgInfo
            ├── Resources/
            └── _CodeSignature/
```
