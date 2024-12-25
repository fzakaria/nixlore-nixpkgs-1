From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pysaml2
Date: Wed, 25 Dec 2024 14:13:07 +0000
Message-ID: <367976.c2561906650@nixpkgs.nixlore.dev>
In-Reply-To: <367976@nixpkgs.nixlore.dev>
References: <367976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367976#issuecomment-2561906650
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
4700074d7d3acfa80840db9c12793de86ae9f9d7 is the first bad commit
commit 4700074d7d3acfa80840db9c12793de86ae9f9d7
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Wed Dec 4 02:47:50 2024 +0100

    python312Packages.pyopenssl: 24.2.1 -> 24.3.0
    
    https://github.com/pyca/pyopenssl/blob/24.3.0/CHANGELOG.rst

 pkgs/development/python-modules/pyopenssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
