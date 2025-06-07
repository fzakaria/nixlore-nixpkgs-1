From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ly: 1.0.3 -> 1.1.0
Date: Sat, 07 Jun 2025 17:03:31 +0000
Message-ID: <414490.c2952757445@nixpkgs.nixlore.dev>
In-Reply-To: <414490@nixpkgs.nixlore.dev>
References: <414490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414490#issuecomment-2952757445
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package outputs look fine and both the `aarch64-linux` and `x86_64-linux` binaries can be run.

I suggest to introduce an `x11Support` flag to enable building without X support and to generate the source tag from `finalAttrs.version`.
