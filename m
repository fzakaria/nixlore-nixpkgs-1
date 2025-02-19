From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxsampler-2.3.1
Date: Wed, 19 Feb 2025 12:56:42 +0000
Message-ID: <371445.c2668578592@nixpkgs.nixlore.dev>
In-Reply-To: <371445@nixpkgs.nixlore.dev>
References: <371445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371445#issuecomment-2668578592
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `gcc13Stdenv` fixes the build issue, so the problem was introduced in the `gcc13 -> gcc14` bump
