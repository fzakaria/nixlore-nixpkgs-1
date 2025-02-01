From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Sat, 01 Feb 2025 11:19:28 +0000
Message-ID: <373527.r2588320300@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527#pullrequestreview-2588320300
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imho, this change makes sense, but it's a bit unfortunate, that we have to replace the `codeowners` dependency for it and roll our own. Even more bash scripting magic.

I recently worked with nushell a bit more and I'm tempted to try rewriting this script in nushell. It's much nicer to work with structured data in nushell, this should make the code much easier to maintain.

@infinisil WDYT in general about introducing nushell in CI?
