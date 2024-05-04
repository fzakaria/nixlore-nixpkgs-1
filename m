From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 04 May 2024 06:21:33 +0000
Message-ID: <290715.c2094045414@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2094045414
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that versioned fetchers are the way to go with how often things change in the javascript package management world. There's just no way we can keep up with maintaining custom lock parsers and fetchers. Same issue with Yarn in https://github.com/NixOS/nixpkgs/issues/254369
