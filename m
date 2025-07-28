From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.6 -> 20.1.8
Date: Mon, 28 Jul 2025 12:08:52 +0000
Message-ID: <414615.c3126935312@nixpkgs.nixlore.dev>
In-Reply-To: <414615@nixpkgs.nixlore.dev>
References: <414615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414615#issuecomment-3126935312
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg failure was also a bit confusing — I guess if there's no SPIRV version available for an LLVM version, we should just not have a libclc attribute, rather than causing an error?
