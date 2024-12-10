From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.langgraph*: 20241206 update
Date: Tue, 10 Dec 2024 02:07:05 +0000
Message-ID: <362648.c2530044054@nixpkgs.nixlore.dev>
In-Reply-To: <362648@nixpkgs.nixlore.dev>
References: <362648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362648#issuecomment-2530044054
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those "rebuild-{darwin,linux} 101-500" tags don't seem right to me. The nixpkgs-review rebuild is 24 or 25 per platform * 2 architectures. Or is it a signal I need to rebase?
