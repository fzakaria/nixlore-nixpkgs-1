From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<name>` as prefix in `types.attrsOf types.submodule` is often unhelpful
Date: Tue, 09 Apr 2024 18:32:33 +0000
Message-ID: <295872.c2045842051@nixpkgs.nixlore.dev>
In-Reply-To: <295872@nixpkgs.nixlore.dev>
References: <295872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295872#issuecomment-2045842051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah. I think `metaName` would be fine because the true meaning of meta is the only one that makes sense here. Can't immediately think of a better alternative that would not be more confusing, but I'm open to alternatives (definitely not `nameName` though!).
