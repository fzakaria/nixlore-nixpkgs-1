From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccid: properly build with new meson build files
Date: Mon, 21 Oct 2024 06:17:01 +0000
Message-ID: <350153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350153
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #350129
Fixes #349249 (probably)

Now builds all required files:
```
/nix/store/pqrl1al573qcpaspfbkbdrxlpgpd5qpk-ccid-1.6.1
├── etc
│   └── reader.conf.d
│       └── libccidtwin
├── lib
│   └── udev
│       └── rules.d
│           └── 92_pcscd_ccid.rules
└── pcsc
    └── drivers
        ├── ifd-ccid.bundle
        │   └── Contents
        │       ├── Info.plist
        │       └── Linux
        │           └── libccid.so
        └── serial
            └── libccidtwin.so
```

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350153
base-commit: 2339cf95488ce3bff7d300291431df55016ffe10
