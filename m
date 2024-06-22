From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] {libGL,libGLU}: use the OpenGL framework on Darwin
Date: Sat, 22 Jun 2024 21:26:01 +0000
Message-ID: <321800.c2184194206@nixpkgs.nixlore.dev>
In-Reply-To: <321800@nixpkgs.nixlore.dev>
References: <321800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321800#issuecomment-2184194206
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Also, the Linux rebuilds should be totally harmless; `libGL` now uses `libglvnd` directly rather than going through a now‐redundant stubs package, but that package just duplicated the headers and `.pc` files already in `libglvnd` anyway, with semantically‐identical content; `libglvnd` is the indirection layer the stubs package was originally created to be.)
