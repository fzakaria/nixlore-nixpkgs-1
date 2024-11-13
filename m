From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Wed, 13 Nov 2024 06:16:43 +0000
Message-ID: <354811.c2472531094@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2472531094
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `github:wolfgangwalther/nixpkgs/no-python-eval-master#legacyPackages.aarch64-linux.conan` builds successfully on `nixbuild.net`.

https://nixbuild.net/builds/3436710?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgu4v_xQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEKbh0QESJAgAEiDnWaYlttcmInSmVstrpB5UVGA_cql6fTnnZakF6avW9RpA27PIPuvi5yD4UgVabWN_JcJz80lYcB4e5wES0rAtFb_wCX4c_Wsx7_pv_00iUuS31xhd_fw15cE2ezSLwHZIDyIiCiArlpOKFbeTzXPGDFMzb2U1nRrMSWrLA2NLNwwvYREDgQ==
