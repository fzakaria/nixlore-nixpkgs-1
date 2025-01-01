From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc
Date: Wed, 01 Jan 2025 07:16:10 +0000
Message-ID: <369527.c2566884843@nixpkgs.nixlore.dev>
In-Reply-To: <369527@nixpkgs.nixlore.dev>
References: <369527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369527#issuecomment-2566884843
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but they turn off the error though...

https://github.com/NixOS/nixpkgs/blob/88195a94f390381c6afcdaa933c2f6ff93959cb4/pkgs/development/compilers/tinycc/default.nix#L93-L98

is there any way to change what compiler is used for the tests?
