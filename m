From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: include `conf.h` in `include/wasmtime`
Date: Thu, 03 Apr 2025 12:36:52 +0000
Message-ID: <394859.c2775652844@nixpkgs.nixlore.dev>
In-Reply-To: <394859@nixpkgs.nixlore.dev>
References: <394859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394859#issuecomment-2775652844
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related upstream issue: https://github.com/bytecodealliance/wasmtime/issues/9382

It's worth nothing that this PR is not merely a workaround that would need to be removed after the upstream issue is fixed. It's a different approach that does not run into the issue in the first place.
