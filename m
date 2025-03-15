From: "azmeuk" <azmeuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: canaille
Date: Sat, 15 Mar 2025 08:52:40 +0000
Message-ID: <389861.c2726361949@nixpkgs.nixlore.dev>
In-Reply-To: <389861@nixpkgs.nixlore.dev>
References: <389861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389861#issuecomment-2726361949
X-GitHub-Login: azmeuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is due to Authlib being too up to date (>=1.5) for this Canaille codebase (0.0.57).
This breaks the test suite, but should not break Canaille.
