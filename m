From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Tue, 04 Mar 2025 06:58:16 +0000
Message-ID: <384972.c2696401669@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#issuecomment-2696401669
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: vulnerabilities [...]

That's a fair a point, I only checked the GHSA ones. I will try to cross check them later. Afaict the squid team has addressed most stuff, which led to the breaking changes. 

> Torn on release notes [...]

I'll try to create a basic note, with a reference to the upstream changelog, and include it in the PR. Given the lack of issues around ESI (going from default on -> off) this hopefully is fine.
