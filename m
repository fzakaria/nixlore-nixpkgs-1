From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Wed, 18 Sep 2024 07:08:29 +0000
Message-ID: <342231.c2357674505@nixpkgs.nixlore.dev>
In-Reply-To: <342231@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#issuecomment-2357674505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `nvrtc` patch should still be required? `tinygrad/runtime/autogen/cuda.py` was just split into `tinygrad/runtime/autogen/cuda.py` and `tinygrad/runtime/autogen/nvrtc.py`: https://github.com/tinygrad/tinygrad/blob/v0.9.2/tinygrad/runtime/autogen/nvrtc.py

Good catch, done !
