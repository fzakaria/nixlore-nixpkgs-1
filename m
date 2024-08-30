From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] starship: add patch for CVE-2024-41815
Date: Fri, 30 Aug 2024 21:59:46 +0000
Message-ID: <337567.r2273551918@nixpkgs.nixlore.dev>
In-Reply-To: <337567@nixpkgs.nixlore.dev>
References: <337567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337567#pullrequestreview-2273551918
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change and the upstream patch look fine. It builds and works as expected, I cannot reproduce the POC anymore.

Result of `nixpkgs-review pr 337567` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- starship

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
