From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 04 Jul 2025 13:22:04 +0000
Message-ID: <422380.c3036270806@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380#issuecomment-3036270806
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the worse situation is to have no reviewer at all on the PR. That being said, would it be complicated to generate randomly the 10 reviewers selected, using the PR number as a random seed ?
