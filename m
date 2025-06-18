From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc64fast-nvme: init at 1.2.0
Date: Wed, 18 Jun 2025 03:22:48 +0000
Message-ID: <411239.c2982521533@nixpkgs.nixlore.dev>
In-Reply-To: <411239@nixpkgs.nixlore.dev>
References: <411239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411239#issuecomment-2982521533
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You didn't install the header:

```
./results/crc64fast-nvme-x86_64-linux
├── bin
│   ├── calculate_pclmulqdq_artifacts
│   ├── crc_64_nvme_checksum
│   └── pclmulqdq_build_table
└── lib
    └── libcrc64fast_nvme.so
```

https://github.com/awesomized/crc64fast-nvme/blob/main/crc64fast_nvme.h
