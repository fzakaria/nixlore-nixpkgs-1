From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: re-enable tests for many packages
Date: Mon, 23 Jun 2025 09:42:59 +0000
Message-ID: <384127.c2995709129@nixpkgs.nixlore.dev>
In-Reply-To: <384127@nixpkgs.nixlore.dev>
References: <384127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384127#issuecomment-2995709129
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the why is that the test passed and alex probably overlooked the fact that the issue stated it was flaky. Let’s disable them.
