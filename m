From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.polars` version should be 0.20.0 but hash points to a different version
Date: Sat, 10 Feb 2024 16:01:02 +0000
Message-ID: <280031.c1937050749@nixpkgs.nixlore.dev>
In-Reply-To: <280031@nixpkgs.nixlore.dev>
References: <280031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280031#issuecomment-1937050749
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so version has been set back to 0.19.12.
I have finally had some luck in compiling the latest polars version in https://github.com/NixOS/nixpkgs/pull/280132
if anyone is interested to test the PR, feel free to post a comment. 
I'm running a nixpkgs-review to check what the update breaks
