From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: make build on Darwin; do not use vendored zlib
Date: Sun, 13 Apr 2025 15:49:05 +0000
Message-ID: <396152.c2800005205@nixpkgs.nixlore.dev>
In-Reply-To: <396152@nixpkgs.nixlore.dev>
References: <396152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396152#issuecomment-2800005205
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does set the linker flags to do it — I suspect zlib is already propagated from some other input, but I could be wrong!
