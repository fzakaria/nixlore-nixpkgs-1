From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Thu, 20 Feb 2025 15:49:46 +0000
Message-ID: <364362.c2671904587@nixpkgs.nixlore.dev>
In-Reply-To: <364362@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#issuecomment-2671904587
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/libeigen/eigen/-/merge_requests/688 is the one which broke eigenrand. The revert patch does not apply cleanly. The override seems to be the good solution then.
