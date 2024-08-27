From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Tue, 27 Aug 2024 09:35:37 +0000
Message-ID: <337521.r2262714373@nixpkgs.nixlore.dev>
In-Reply-To: <337521@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#pullrequestreview-2262714373
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the PR! Prisma 5.18 is not buildable with the latest Rust, please wait until Prisma 5.19 is released later today and bump it here in this PR. No need to cherry-pick any changes, it's the release day today.
