From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: 3.0.0 -> 3.1.0
Date: Wed, 06 Mar 2024 12:37:13 +0000
Message-ID: <289941.c1980778358@nixpkgs.nixlore.dev>
In-Reply-To: <289941@nixpkgs.nixlore.dev>
References: <289941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289941#issuecomment-1980778358
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this update broke stuff due to https://github.com/leanprover/elan/pull/121 interacting badly with the generated wrapper: https://leanprover.zulipchat.com/#narrow/stream/270676-lean4/topic/elan.203.2E1.2E0.2F3.2E1.2E1.20on.20Nixpkgs
