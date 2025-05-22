From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: fix `sixel` feature support
Date: Thu, 22 May 2025 20:50:37 +0000
Message-ID: <409823.c2902537070@nixpkgs.nixlore.dev>
In-Reply-To: <409823@nixpkgs.nixlore.dev>
References: <409823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409823#issuecomment-2902537070
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The linker sometimes crashes on x86_64-darwin. If it builds after a retry, it’s probably fine. If it keeps crashing, you may be able to use LLD instead of ld64.
> 
> ld64 is an old C++ codebase with UB lurking. There’s some work I’d like to do on it, but that’s a ways off.

Thanks for coming by @reckenrode!
