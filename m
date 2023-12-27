From: "pcleavelin" <pcleavelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Odin
Date: Wed, 27 Dec 2023 18:29:47 +0000
Message-ID: <275919.c1870535667@nixpkgs.nixlore.dev>
In-Reply-To: <275919@nixpkgs.nixlore.dev>
References: <275919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275919#issuecomment-1870535667
X-GitHub-Login: pcleavelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here is the override](https://gist.github.com/pcleavelin/c4d966a061b149213dfffee4ff570acd) I'm using for my project. It doesn't have any switching based on OS, and my `installPhase` override probably isn't necessary either. Honestly, the `postPatch` is probably the only thing needed to stop the seg faulting.
