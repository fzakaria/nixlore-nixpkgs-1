From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.qpsolvers: specify optional dependencies
Date: Thu, 08 Feb 2024 07:13:21 +0000
Message-ID: <287076.c1933481527@nixpkgs.nixlore.dev>
In-Reply-To: <287076@nixpkgs.nixlore.dev>
References: <287076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287076#issuecomment-1933481527
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The convention is to name everything exactly like upstream: https://github.com/qpsolvers/qpsolvers/blob/65050939b6f32cf2e86c5bf9bcc3019427809d5c/pyproject.toml#L35-L49

i guess that makes it non-ambiguous. oh and gurobi python package is gurobipy (so correct in nixpkgs) and they alias it -- weird.
