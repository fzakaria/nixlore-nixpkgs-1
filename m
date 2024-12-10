From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prs: no longer able to find skim at runtime
Date: Tue, 10 Dec 2024 23:10:36 +0000
Message-ID: <364057.c2533178367@nixpkgs.nixlore.dev>
In-Reply-To: <364057@nixpkgs.nixlore.dev>
References: <364057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364057#issuecomment-2533178367
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit confusing. At first glance, it looks like prs can build in skim, or exec out to it. I would assume we would just use the built-in variant? But from the error message above, it feels like our nixpkgs build is looking for `skim` on PATH, maybe without the required derivation adjustments.
