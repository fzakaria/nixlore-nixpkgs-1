From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin stdenv fixes needed for llvm_19
Date: Sun, 03 Nov 2024 01:39:31 +0000
Message-ID: <353229.r2411765770@nixpkgs.nixlore.dev>
In-Reply-To: <353229@nixpkgs.nixlore.dev>
References: <353229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353229#pullrequestreview-2411765770
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM; couple nits. Probably best to land this after branch‐off as otherwise we’ll be building `file` during bootstrap for no reason?
