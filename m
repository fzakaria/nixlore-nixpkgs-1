From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: fix justStaticExecutables on aarch64-darwin
Date: Tue, 11 Jun 2024 12:25:11 +0000
Message-ID: <318961.r2110285552@nixpkgs.nixlore.dev>
In-Reply-To: <318961@nixpkgs.nixlore.dev>
References: <318961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318961#pullrequestreview-2110285552
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've also tested this, it runs fine, and I see no real reason why this workaround would affect these packages more than others; for instance the other architectures work fine without these stray references.

Thanks!

Reviewed-by: roberth <roberth@users.noreply.github.com>
