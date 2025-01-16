From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.3.0 -> 3.4.1
Date: Thu, 16 Jan 2025 00:19:24 +0000
Message-ID: <373845.c2594196257@nixpkgs.nixlore.dev>
In-Reply-To: <373845@nixpkgs.nixlore.dev>
References: <373845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373845#issuecomment-2594196257
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 3.4.1 with the regression fix. Flagged the PR as security related, out of caution, for the new use-after-free even if it does not look exploitable.
