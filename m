From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 28.3 -> 29.0
Date: Fri, 29 Nov 2024 12:20:35 +0000
Message-ID: <359933.c2507709618@nixpkgs.nixlore.dev>
In-Reply-To: <359933@nixpkgs.nixlore.dev>
References: <359933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359933#issuecomment-2507709618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recap:

- `protobuf.tests` build on all platforms 🎉
- `mitmproxy` builds on linux but cannot be tested on darwin (broken `rustc`)
- `python312Packages.jaxlib` builds fine on `x86_64-linux` (`python312Packages.jax` fails for unrelated reasons)
