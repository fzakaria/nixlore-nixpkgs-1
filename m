From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Tue, 13 Aug 2024 07:15:12 +0000
Message-ID: <334216.c2285516044@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2285516044
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also looks like the pkg-config file has been installed in the `dev` output:

```
/nix/store/rr2bj6yaa3xn23bakcrhsz756vawyzb0-pcsclite-2.2.3-dev 
❯ tree
.
├── bin
│  └── pcsc-spy
├── include
│  └── PCSC
│     ├── debuglog.h
│     ├── ifdhandler.h
│     ├── pcsclite.h
│     ├── reader.h
│     ├── winscard.h
│     └── wintypes.h
├── lib
│  └── pkgconfig
│     └── libpcsclite.pc
└── nix-support
   └── propagated-build-inputs
```
