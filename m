From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:00:03 +0000
Message-ID: <419481.c3000627823@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-3000627823
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, there's a bigger problem here:

```
Error: Unhandled error: HttpError: Only the first 1000 search results are available
```

I don't see a quick fix (if at all) for that, so reverting now...
