From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.(has|)attrByPath: Don't needlessly allocate lists in loop
Date: Sun, 26 Nov 2023 22:39:02 +0000
Message-ID: <270133.r1749436715@nixpkgs.nixlore.dev>
In-Reply-To: <270133@nixpkgs.nixlore.dev>
References: <270133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270133#pullrequestreview-1749436715
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Implementation looking good! (let's wait for CI here too though)

PS: Your code formatting stands out, it's totally unlike https://github.com/NixOS/rfcs/pull/166 :sweat_smile:, but I'll never complain about formatting (unless it's really bad). If ever I'll let CI do that after the RFC. If you have any thoughts about the RFC, feedback is appreciated there!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
