From: "ntamas" <ntamas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] igraph: 0.10.9 -> 0.10.10
Date: Wed, 21 Feb 2024 12:30:27 +0000
Message-ID: <288639.c1956548135@nixpkgs.nixlore.dev>
In-Reply-To: <288639@nixpkgs.nixlore.dev>
References: <288639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288639#issuecomment-1956548135
X-GitHub-Login: ntamas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to retry the build? This particular test is flaky on certain architectures due to a numerical instability in ARPACK. Retrying the build might help. If it still fails after a retry, let me know and I'll look into this (or just disable the test).
