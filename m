From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Thu, 03 Apr 2025 07:00:10 +0000
Message-ID: <395593.r2738723472@nixpkgs.nixlore.dev>
In-Reply-To: <395593@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#pullrequestreview-2738723472
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not blocking, but this should be marked as broken if `config.cudaSupport` is false — that would avoid the need to use `torchWithCuda`.

Reviewed-by: ConnorBaker <ConnorBaker@users.noreply.github.com>
