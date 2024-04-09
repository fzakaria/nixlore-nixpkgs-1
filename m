From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<name>` as prefix in `types.attrsOf types.submodule` is often unhelpful
Date: Tue, 09 Apr 2024 18:01:59 +0000
Message-ID: <295872.c2045799384@nixpkgs.nixlore.dev>
In-Reply-To: <295872@nixpkgs.nixlore.dev>
References: <295872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295872#issuecomment-2045799384
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point on the `Of`, `attrsWith` sounds good.

And oh actually indeed, this would effectively implement [this](https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-832355903) and therefore also solve that problem! I still think it should be called `metaName` though, or at least definitely not `name` to avoid confusion with the attribute `name` of the definitions
