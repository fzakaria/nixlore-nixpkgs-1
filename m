From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.11] rspamd: 3.10.2 -> 3.11.1
Date: Wed, 23 Apr 2025 08:17:33 +0000
Message-ID: <395187.c2823451896@nixpkgs.nixlore.dev>
In-Reply-To: <395187@nixpkgs.nixlore.dev>
References: <395187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395187#issuecomment-2823451896
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo This might be related to vectorscan's arch autodetection: 

https://cache.nixos.org/log/1igdlhsll088h8wk533xxbfkihw9axnj-vectorscan-5.4.11.drv
```
-- Performing Test HAS_ARCH_SKYLAKE
-- Performing Test HAS_ARCH_SKYLAKE - Success
-- Performing Test HAS_ARCH_ICELAKE
-- Performing Test HAS_ARCH_ICELAKE - Success
-- Performing Test HAVE_SSE42
-- Performing Test HAVE_SSE42 - Success
-- Performing Test HAVE_AVX2
-- Performing Test HAVE_AVX2 - Success
-- Performing Test HAVE_AVX512
-- Performing Test HAVE_AVX512 - Success
-- Performing Test HAVE_AVX512VBMI
-- Performing Test HAVE_AVX512VBMI - Success
-- ARCH_C_FLAGS   : -msse4.2
-- ARCH_CXX_FLAGS : -msse4.2
```

Does the CPU you are using support the `sse4_2` flag?
