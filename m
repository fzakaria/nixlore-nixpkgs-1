From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Mon, 06 Jan 2025 21:32:34 +0000
Message-ID: <371519.c2573964080@nixpkgs.nixlore.dev>
In-Reply-To: <371519@nixpkgs.nixlore.dev>
References: <371519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519#issuecomment-2573964080
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are quite a few cases (62 as of now) where `incompatible-pointer-types` are disabled instead of patching: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20env%20NIX_CFLAGS_COMPILE%20%3D%20%22-Wno-error%3Dincompatible-pointer-types%22&type=code, what should we do about those?
