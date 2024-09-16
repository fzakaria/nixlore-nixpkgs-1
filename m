From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1 -> 7.1.1
Date: Mon, 16 Sep 2024 18:55:00 +0000
Message-ID: <340523.c2353678921@nixpkgs.nixlore.dev>
In-Reply-To: <340523@nixpkgs.nixlore.dev>
References: <340523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340523#issuecomment-2353678921
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the failure on x86_64 be a simple name mismatch: The `nixpkgs-review` run of @gshpychka says that `texinfo` could be built, mine said that `texinfo7` could not be built. And as I said, I did not observe a single build failure. I'll let it run overnight and see if that was the issue...
