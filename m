From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 15:40:09 +0000
Message-ID: <419481.c3001002764@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-3001002764
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Rebuild labelling on https://github.com/NixOS/nixpkgs/pull/419601 seems to be broken. Is this PR related? https://github.com/NixOS/nixpkgs/actions/runs/15854576777/job/44697055265?pr=419601#step:4:230 saying that eval was pending makes me suspicious of https://github.com/NixOS/nixpkgs/commit/63b9355ed892b715a881f95e71fc3c22c67bb641, because Eval / compare completed before that job started.</s>

Oh, it just labeled while I was writing this report :).
