From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gradle update script runnable on macos
Date: Sat, 18 Jan 2025 04:56:51 +0000
Message-ID: <374074.c2599528742@nixpkgs.nixlore.dev>
In-Reply-To: <374074@nixpkgs.nixlore.dev>
References: <374074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374074#issuecomment-2599528742
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I looked into this previously, but never bothered to make a PR. Another potential solution would be to add `-o pid` to the `ps` invocation.
