From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Fri, 18 Jul 2025 06:45:46 +0000
Message-ID: <385073.c3087342403@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3087342403
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another aspect to backporting release notes, though - both with the status-quo as the proposal in this thread:

Technically "backporting a release note item" should always *remove* the item from the unstable release notes, too. That's because the release notes are a changelog between major versions. And if feature X is added in 25.05, then it should *not* show up in 25.11 anymore - even if the addition to both came in the 25.11 cycle.
