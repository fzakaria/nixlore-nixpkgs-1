From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: necessity of `meta.mainProgram`
Date: Tue, 16 Jan 2024 09:57:31 +0000
Message-ID: <281276.c1893413159@nixpkgs.nixlore.dev>
In-Reply-To: <281276@nixpkgs.nixlore.dev>
References: <281276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281276#issuecomment-1893413159
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I interpret that mainProgram is required for any derivation that has something executable in $out/bin

not correct.

for example, pkgs.coreutils  has something executable in $out/bin, but it should not have a mainProgram, because what would be the mainProgram of coreutils

hence, .... "when appropriate"
