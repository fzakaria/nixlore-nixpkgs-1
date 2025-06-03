From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier (using markdown lists)
Date: Tue, 03 Jun 2025 07:28:23 +0000
Message-ID: <406256.rc2122966271@nixpkgs.nixlore.dev>
In-Reply-To: <406256.rc2122790235@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev> <406256.rc2122790235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256#discussion_r2122966271
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md

Wrapping lines at a number of characters makes diffs much harder to read than "one sentence per line".

I looked into linting for this a while ago and there is a plugin for markdownlint: https://github.com/aepfli/markdownlint-rule-max-one-sentence-per-line. IIRC it was not upstreamed, because this is hard to get right - not every `.` ends a sentence, after all...
