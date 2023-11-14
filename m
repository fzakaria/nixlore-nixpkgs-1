From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: Add koka
Date: Tue, 14 Nov 2023 04:03:47 +0000
Message-ID: <267000.r1728774274@nixpkgs.nixlore.dev>
In-Reply-To: <267000@nixpkgs.nixlore.dev>
References: <267000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267000#pullrequestreview-1728774274
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this @akirak, looks good to me! I did just make one small change to the queries, so you might want to update the rev to include that. There's also a fix for the `scoped` keyword coming (see https://github.com/helix-editor/helix/pull/8727#issuecomment-1809508439).
