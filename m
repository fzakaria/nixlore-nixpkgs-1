From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 26.0.1 -> 27.0.0
Date: Wed, 18 Dec 2024 20:03:55 +0000
Message-ID: <359626.c2552168762@nixpkgs.nixlore.dev>
In-Reply-To: <359626@nixpkgs.nixlore.dev>
References: <359626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359626#issuecomment-2552168762
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change https://github.com/bytecodealliance/wasmtime/pull/9477/files alters the C api. For this reason I don't think this is backportable to 24.11
