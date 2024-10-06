From: "Faeranne" <Faeranne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: mark as known vulnerable
Date: Sun, 06 Oct 2024 16:19:56 +0000
Message-ID: <346797.c2395495699@nixpkgs.nixlore.dev>
In-Reply-To: <346797@nixpkgs.nixlore.dev>
References: <346797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346797#issuecomment-2395495699
X-GitHub-Login: Faeranne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an immediate solution, but this and Duckstation seem like perfect reasons to have an `unmaintained` flag of some kind.  something that says "we don't know of any vulnerabilities, but it very well could go bust at any moment".  Would also help in the future when a package starts failing builds, to know that said package has no maintainer, and should be marked deprecated, or in the event of a security issue, marked vulnerable.  Maybe a system like this already exists internally, but if not, this could be a good indicator for others, throwing a warning for users when used.
