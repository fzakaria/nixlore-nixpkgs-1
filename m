From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: avoid using system curl on darwin (again)
Date: Sat, 01 Mar 2025 14:03:11 +0000
Message-ID: <385702.r2652483743@nixpkgs.nixlore.dev>
In-Reply-To: <385702@nixpkgs.nixlore.dev>
References: <385702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385702#pullrequestreview-2652483743
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, seems sensible. I have to tweak the sandbox setting whenever I build Rust currently, which is super annoying. Not tested myself yet, but thanks for fixing this.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
