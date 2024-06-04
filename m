From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: debase
Date: Tue, 04 Jun 2024 16:56:44 +0000
Message-ID: <317240.c2147997613@nixpkgs.nixlore.dev>
In-Reply-To: <317240@nixpkgs.nixlore.dev>
References: <317240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317240#issuecomment-2147997613
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed it bundles a vastly outdated version (2.0) of a [dead project](https://github.com/nodejs/http-parser),  which makes it quite risky. It also oddly bundles its own `libgit2`, and I couldn't get it to use the system `libgit2`.
