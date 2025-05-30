From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2022-08-08 -> 2025-03-20 (+ by-name move and maintainer update)
Date: Fri, 30 May 2025 12:07:49 +0000
Message-ID: <389211.c2922217377@nixpkgs.nixlore.dev>
In-Reply-To: <389211@nixpkgs.nixlore.dev>
References: <389211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389211#issuecomment-2922217377
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err, it was somehow gperftools AND libjxl, although I'm not actually sure how this got pulled into each of those (with two different versions - lkl and lklWithFirewall)

The PR seems to work to get past those build errors but this is what I'm looking at:
`[1/22/5765 built, 0.0 MiB DL] building openssl-3.4.1 (buildPhase): gcc  -I. -Iinclude -Iproviders/common/include -Iproviders/implementations/include  -DAES_ASM -DBSAES_ASM -DCMLL_ASM -DECP_NISTZ256_ASM -DGHASH_A`
so it will take a while before I can check if the system snapshot actually works.
