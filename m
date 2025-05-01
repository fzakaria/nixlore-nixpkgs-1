From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: update derivation hashes
Date: Thu, 01 May 2025 19:11:17 +0000
Message-ID: <403390.c2845535133@nixpkgs.nixlore.dev>
In-Reply-To: <403390@nixpkgs.nixlore.dev>
References: <403390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403390#issuecomment-2845535133
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to add a test to the formula that runs `nh --version` and checks the output. That'd probably be best. I'm not familiar with writing these, but I might try it.

(This is, of course, not blocking for this PR, like my previous comments)
