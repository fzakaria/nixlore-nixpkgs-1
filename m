From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nv-codec-headers: recreate under by-name
Date: Sun, 07 Jul 2024 12:46:13 +0000
Message-ID: <324199.c2212438351@nixpkgs.nixlore.dev>
In-Reply-To: <324199@nixpkgs.nixlore.dev>
References: <324199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324199#issuecomment-2212438351
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite get it:

```
=> nix build .#nv-codec-headers-12
path '/home/aleksana/works/nixpkgs/pkgs/by-name/nv/nv-codec-headers' does not contain a 'flake.nix', searching up

=> tree ./result/
./result/
├── include
│   └── ffnvcodec
│       ├── dynlink_cuda.h
│       ├── dynlink_cuviddec.h
│       ├── dynlink_loader.h
│       ├── dynlink_nvcuvid.h
│       └── nvEncodeAPI.h
└── lib
    └── pkgconfig
        └── ffnvcodec.pc

5 directories, 6 files
```

Looks normal?
