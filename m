From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsclite: move binaries, polkit, systemd files to out, move libraries to lib
Date: Fri, 26 Jan 2024 19:26:31 +0000
Message-ID: <283452.c1912578205@nixpkgs.nixlore.dev>
In-Reply-To: <283452@nixpkgs.nixlore.dev>
References: <283452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283452#issuecomment-1912578205
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this and my yubikey works, I believe I did build everything correctly:
```
result
├── bin
│   └── pcscd
├── lib
│   └── systemd
│       └── system
│           ├── pcscd.service
│           └── pcscd.socket
├── sbin -> bin
└── share
    └── polkit-1
        └── actions
            └── org.debian.pcsc-lite.policy
```
Merging this should fix [#280826](https://github.com/NixOS/nixpkgs/issues/280826)
