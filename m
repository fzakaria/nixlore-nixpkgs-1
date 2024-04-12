From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prooftree: use prefixKey
Date: Fri, 12 Apr 2024 22:09:18 +0000
Message-ID: <302405.c2052623634@nixpkgs.nixlore.dev>
In-Reply-To: <302405@nixpkgs.nixlore.dev>
References: <302405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302405#issuecomment-2052623634
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've mostly made those refactors in the OCaml ecosystem, where the main devs are aware of `prefixKey` and apply it extensively, I believe.

I'm interested in doing a treewide one, but I have no idea how to identify the pattern properly. By filtering whether `configureFlags` or `configurePhase` contain `prefix` in each package?
