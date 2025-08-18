From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbsigntool aarch64 cross
Date: Mon, 18 Aug 2025 08:49:17 +0000
Message-ID: <300071.c3195728023@nixpkgs.nixlore.dev>
In-Reply-To: <300071@nixpkgs.nixlore.dev>
References: <300071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300071#issuecomment-3195728023
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still persists.

> have sbsigntools vendor the C files from ccan, which seems to be how ccan is designed to be used

I think this is the way to go. This is also what Arch seems to do: https://gitlab.archlinux.org/archlinux/packaging/packages/sbsigntools/-/blob/main/PKGBUILD?ref_type=heads#L36
