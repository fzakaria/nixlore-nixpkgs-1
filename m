From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delta: add missing zlib dependency on Darwin
Date: Tue, 31 Dec 2024 15:05:10 +0000
Message-ID: <366745.c2566520066@nixpkgs.nixlore.dev>
In-Reply-To: <366745@nixpkgs.nixlore.dev>
References: <366745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366745#issuecomment-2566520066
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this should be unconditional (it just so happens that GCC can compile the vendored `zlib` for now, I think it would be broken in `pkgsLLVM` on Linux too).
