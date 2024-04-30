From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlivePackages: init
Date: Tue, 30 Apr 2024 07:28:22 +0000
Message-ID: <289854.c2084585497@nixpkgs.nixlore.dev>
In-Reply-To: <289854@nixpkgs.nixlore.dev>
References: <289854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289854#issuecomment-2084585497
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so I *did* break something! What's the idiomatic approach to packages with the same name? Surely this is not the first time. We could go back to prefixing the TeX Live package names with `texlive-`, `texliveYYYY-` or `texliveYYYY.rNNNNN-`. It is how e.g. perl, python, etc packages are set up.

> On #307739, perhaps we could apply some low`meta.prioriy` as a bandaid?

Also good, we must find ways to discourage installing those packages directly.
