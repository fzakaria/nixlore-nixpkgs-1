From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove useFetchCargoVendor
Date: Sat, 26 Apr 2025 22:46:37 +0000
Message-ID: <402152.c2832684377@nixpkgs.nixlore.dev>
In-Reply-To: <402152@nixpkgs.nixlore.dev>
References: <402152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402152#issuecomment-2832684377
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have anything against the removal from the docs.

`useFetchCargoVendor = true` is a NOOP for 25.05, but required if we want to backport PRs to 24.11
So: it doesn't hurt if it's there.
After 24.11 goes out of support we'll have no reason to keep setting it, then we can get rid of it.


My view is, reviewers should either ignore it or recommend adding it (stating that it is required for an easy backport).
I don't know why people would recommend removing it, though.
Where are people nitpicking about this? Could you share a link?
