From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symengine: 0.10.1 -> 0.11.1
Date: Wed, 15 Nov 2023 17:59:00 +0000
Message-ID: <267437.c1813004726@nixpkgs.nixlore.dev>
In-Reply-To: <267437@nixpkgs.nixlore.dev>
References: <267437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267437#issuecomment-1813004726
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there is an issue with symengine/flint using a different openblas then numpy causing a conflict, causing the breakage of qiskit dependencies. Might be worth looking into as part of the update. See https://github.com/NixOS/nixpkgs/issues/247718#issuecomment-1812875720
