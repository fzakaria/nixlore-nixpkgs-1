From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langchain-core: 0.3.44 -> 0.3.47
Date: Mon, 24 Mar 2025 18:13:13 +0000
Message-ID: <392314.c2749018298@nixpkgs.nixlore.dev>
In-Reply-To: <392314@nixpkgs.nixlore.dev>
References: <392314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392314#issuecomment-2749018298
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. ~~The `langchain-chroma` breakage is due to it not having a recent release (last release was February). I'm investigating and will file a bug w/ Langchain if needed.~~
2. ~~The `langgraph` breakages are due to them needing an upgrade. I have one mostly ready to go, I'll go push out the PR~~

EDIT: Both breakages appear due to upstream component breakages.
