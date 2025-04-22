From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shell-gpt: Add missing dependencies for functions feature.
Date: Tue, 22 Apr 2025 11:25:39 +0000
Message-ID: <400812.c2821019481@nixpkgs.nixlore.dev>
In-Reply-To: <400812@nixpkgs.nixlore.dev>
References: <400812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400812#issuecomment-2821019481
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing strategy: 
1. `./result/bin/sgpt --install-functions`
2. `./result/bin/sgpt --functions "what are the contents of the folder .."`
3. Expected output should have the contents of the parent folder in the LLM's reply.
