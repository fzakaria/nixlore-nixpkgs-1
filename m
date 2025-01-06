From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: remove obsolete Darwin cruft
Date: Mon, 06 Jan 2025 02:28:03 +0000
Message-ID: <371316.c2572100187@nixpkgs.nixlore.dev>
In-Reply-To: <371316@nixpkgs.nixlore.dev>
References: <371316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371316#issuecomment-2572100187
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun, it does indeed seem to lead to a `libtool` error for `subversionClient`. I’ll look into it tomorrow. The compiler warnings and framework packages are definitely no longer required, but if we still need the `autogen.sh` invocation it can probably just be made unconditional.
