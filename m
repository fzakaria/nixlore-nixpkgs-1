From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt-tests: add cross compilation support
Date: Wed, 23 Apr 2025 16:29:46 +0000
Message-ID: <401020.r2787954618@nixpkgs.nixlore.dev>
In-Reply-To: <401020@nixpkgs.nixlore.dev>
References: <401020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401020#pullrequestreview-2787954618
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don’t think it makes sense to include `gcc` as an explicit dependency as the C compiler (which might not be GCC but Clang for example) is already provided through `stdenv`.
