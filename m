From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] guardian-agent: remove
Date: Thu, 13 Jun 2024 19:48:31 +0000
Message-ID: <319609.r2116778292@nixpkgs.nixlore.dev>
In-Reply-To: <319609@nixpkgs.nixlore.dev>
References: <319609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319609#pullrequestreview-2116778292
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The removal is not OK on 24.05 IMO, the package can be tagged with `knownVulnerabilities` instead.
