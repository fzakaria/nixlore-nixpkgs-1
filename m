From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: disable broken tests
Date: Tue, 13 May 2025 01:26:01 +0000
Message-ID: <405978.c2874754802@nixpkgs.nixlore.dev>
In-Reply-To: <405978@nixpkgs.nixlore.dev>
References: <405978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405978#issuecomment-2874754802
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the difference. My tests run with a relaxed sandbox on darwin. The problem appeared in most of `test_history` when testing distributed operation, so I disabled `test_history.py` for all. 

Apologies for the extra work.
