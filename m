From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbench-pro: unpin fmt
Date: Sat, 26 Oct 2024 15:14:58 +0000
Message-ID: <350056.c2439617130@nixpkgs.nixlore.dev>
In-Reply-To: <350056@nixpkgs.nixlore.dev>
References: <350056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350056#issuecomment-2439617130
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prepared a replacement for this PR using a newer upstream commit and without dependency on `fmt`. However, it needs `glaze`, which has pending PR #351455. If it gets merged, I'll push the termbench-pro PR.
