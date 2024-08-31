From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrtools: fix riscv64-linux build
Date: Sat, 31 Aug 2024 13:09:18 +0000
Message-ID: <338586.c2322892910@nixpkgs.nixlore.dev>
In-Reply-To: <338586@nixpkgs.nixlore.dev>
References: <338586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338586#issuecomment-2322892910
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build pkgsCross.riscv64.cdrtools

None of the cross compiles work AFAIK. This PR only fixes the native compilation.
