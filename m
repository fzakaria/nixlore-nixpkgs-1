From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Sun, 01 Sep 2024 01:02:40 +0000
Message-ID: <305146.c2323097585@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2323097585
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that old LLDB versions are soon going to be one of the few things [keeping SWIG 3 around](https://github.com/NixOS/nixpkgs/pull/337624), although it would probably be reasonable to support fewer LLDB versions than LLVM versions.
