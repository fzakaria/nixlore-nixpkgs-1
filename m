From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/sysroot: remove
Date: Wed, 19 Mar 2025 17:06:52 +0000
Message-ID: <378006.c2737425172@nixpkgs.nixlore.dev>
In-Reply-To: <378006@nixpkgs.nixlore.dev>
References: <378006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378006#issuecomment-2737425172
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we backport this PR? This will make backporting #382550 much easier by eliminating the sysroot-related global assertion.
