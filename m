From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 08:55:26 +0000
Message-ID: <417463.c2979518445@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979518445
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makes me wonder how github would render a PR URL in an error annotation?
> 
> E.g. would it shorten it to a clickable `#1234` link, like it does in comments?

IIRC (but can't tell exactly where that was), links are not made clickable in annotations. But maybe I'm confusing that with something else, not sure. I can test, eventually. But for here, I think this will work nicely already - assuming that errors are the exception and a manual copy for that PR number is quickly done. It's just very annoying to do that for 30 or more PRs in a log.
