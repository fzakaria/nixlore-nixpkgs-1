From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Wed, 25 Jun 2025 07:34:27 +0000
Message-ID: <419654.c3003702478@nixpkgs.nixlore.dev>
In-Reply-To: <419654@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#issuecomment-3003702478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work better, but the stale label is still not right in:
- #288171
- #288665
- #288822
- #289071
- #290077
- [...]

The stale label already works a lot better in many cases, also better than the stale bot's labeling, so far. But, I didn't find the pattern why the above are wrongly labeled, yet.
