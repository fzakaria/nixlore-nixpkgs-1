From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 00:54:31 +0000
Message-ID: <421104.r2969627868@nixpkgs.nixlore.dev>
In-Reply-To: <421104@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#pullrequestreview-2969627868
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm generally positive for more compact, direct and active language. Too direct however may be difficult to read to some, depending to how often you're exposed to it.

After doing a narrow-focused "compression" pass we could then "zoom out" and rethink whether all paragraphs or sections are even needed at all in a followup PR.

Stripping trailing `/` from urls may save a byte, but the resulting url is semantically different (A trailing slash usually implies `/index`). Stripping the trailing slash usually causes the server to have to redirect the user, increasing latency. Servers that don't rewrite the url and which make use of relative urls may even break.
