From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Thu, 25 Jan 2024 23:45:39 +0000
Message-ID: <283842.c1911178115@nixpkgs.nixlore.dev>
In-Reply-To: <283842@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#issuecomment-1911178115
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vllm as is still needed some work and wasn't working properly with cuda. If you've got it working for rocm, we could merge an early version with that only. (if you ever want to submit a PR for vllm, you don't need to credit me at all, you can just copy paste what you feel is useful and put me as a maintainer).
transformers is already at 4.37.1 on master.
there are some elements that could be merged relatively quickly, but I feel it would best be to break it down into smaller PRs that are easier to test and review.
