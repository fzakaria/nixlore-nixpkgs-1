From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Sat, 17 Feb 2024 13:11:05 +0000
Message-ID: <283842.c1950132231@nixpkgs.nixlore.dev>
In-Reply-To: <283842@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#issuecomment-1950132231
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently re-testing CUDA build after rebase on master, for ROCm it requires
- https://github.com/NixOS/nixpkgs/pull/286720
- https://github.com/NixOS/nixpkgs/pull/286763
