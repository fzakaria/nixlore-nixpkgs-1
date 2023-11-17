From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Fri, 17 Nov 2023 14:18:57 +0000
Message-ID: <267876.c1816512204@nixpkgs.nixlore.dev>
In-Reply-To: <267876@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#issuecomment-1816512204
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing this!
Maybe we can fix aarch64 static with this too (later).
I wonder how this behaves with packages like rust-hypervisor-firmware, which was [broken by the fast_cross wrapper](https://github.com/NixOS/nixpkgs/pull/257345) because it uses a custom sysroot already.
