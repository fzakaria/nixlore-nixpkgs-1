From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Thu, 09 Apr 2026 10:33:47 +0000
Message-ID: <403127.c4213464996@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#issuecomment-4213464996
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been almost a year, and many of the changes here have been already done in `master`.

- meta block cleanup is done
- pythonOlder is now obsolete for Python 3.9

So I rebased and kept the only meaningful change which is the fetch from GitHub instead of PyPI.

Then I converted it from the `rec {}` style to the more modern lambda syntax, and finally I updated to the latest upstream version.

PTAL.
