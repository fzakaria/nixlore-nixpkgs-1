From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Fri, 02 Feb 2024 10:49:27 +0000
Message-ID: <262107.c1923552524@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1923552524
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While fully reproducing ofborg checks is complicated, here it is just `nix-build './nixpkgs-pr-checkout' -A sbcl` that fails. Can reproduce locally on x86_64-linux, would expect the same to happen with a stock NixOS VM. (I am using Nixpkgs kernel and Nixpkgs Nix with not that exotic of a configuration, so sandboxing should work the same).

A build does take a long time, indeed…

(I wonder if ECL would be faster or slower)
