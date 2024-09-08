From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hspec-discover-2.7.10
Date: Sun, 08 Sep 2024 10:38:06 +0000
Message-ID: <340320.c2336634544@nixpkgs.nixlore.dev>
In-Reply-To: <340320@nixpkgs.nixlore.dev>
References: <340320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340320#issuecomment-2336634544
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try zeroing in more on what the issue actually is. In particular:

- What is the nixpkgs revision that causes this failure?
- Try reducing the reproducer. The dependency closure for your flake is huge. Ideally, reproduce the failure with just nixpkgs as the input.
- Get a full build log for the failing derivation.
