From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Thu, 23 Jan 2025 17:32:41 +0000
Message-ID: <375431.c2610526775@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-2610526775
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be of interest to the Darwin bootstrap. It would allow the bootstrap-specific hacks in the LLVM derivations to be removed. It might even make it possible to rely on the wrapper definitions in LLVM instead of inlining them into the bootstrap.
