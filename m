From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-telegram: fix build
Date: Fri, 10 Nov 2023 22:10:37 +0000
Message-ID: <266737.c1806504710@nixpkgs.nixlore.dev>
In-Reply-To: <266737@nixpkgs.nixlore.dev>
References: <266737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266737#issuecomment-1806504710
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain why/how/when it fails?

We replaced `find_library` call with full path, but test expects `find_library` mock call. So now it fails.
