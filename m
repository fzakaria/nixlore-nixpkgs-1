From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.16.0 -> 0.17.0
Date: Fri, 18 Oct 2024 10:42:48 +0000
Message-ID: <348762.c2422170811@nixpkgs.nixlore.dev>
In-Reply-To: <348762@nixpkgs.nixlore.dev>
References: <348762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348762#issuecomment-2422170811
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the default of `GOTOOLCHAIN` being `auto`, it means `go build` outside nixpkgs will in fact build with `1.22`.

> https://go.dev/doc/toolchain
> In the standard configuration, the go command uses its own bundled toolchain when that toolchain is at least as new as the go or toolchain lines in the main module or workspace. For example, when using the go command bundled with Go 1.21.3 in a main module that says go 1.21.0, the go command uses Go 1.21.3. When the go or toolchain line is newer than the bundled toolchain, the go command runs the newer toolchain instead. For example, when using the go command bundled with Go 1.21.3 in a main module that says go 1.21.9, the go command finds and runs Go 1.21.9 instead.
