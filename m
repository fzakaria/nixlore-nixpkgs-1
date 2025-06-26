From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg-tool-unwrapped: 2025-05-19 -> 2025-07-21
Date: Thu, 26 Jun 2025 20:40:02 +0000
Message-ID: <413467.c3009928101@nixpkgs.nixlore.dev>
In-Reply-To: <413467@nixpkgs.nixlore.dev>
References: <413467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413467#issuecomment-3009928101
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gracicot The environment variables are not printed, which makes the CI fail. I checked out the binaries built by the CI, and it looks like the wrapper was not built, which explains the failure

Now, I don't know why the wrapper is not being built. `doWrap` is true by default, and I don't see where it could be disabled
