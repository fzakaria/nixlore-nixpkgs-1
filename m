From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] cargo,clippy,rustc,rustfmt: 1.81.0 -> 1.82.0
Date: Thu, 24 Oct 2024 10:39:27 +0000
Message-ID: <349348.c2434918484@nixpkgs.nixlore.dev>
In-Reply-To: <349348@nixpkgs.nixlore.dev>
References: <349348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349348#issuecomment-2434918484
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs has a strong cross/non-cross distinction, so doing that would be difficult for us.

Does bootstrapping 1.82.0 from upstream's 1.82.0 binary work? We should be able to do that for RISC-V native builds if this is important to somebody!
