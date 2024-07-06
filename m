From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] opentelemetry-collector: 0.101.0 -> 0.103.0
Date: Sat, 06 Jul 2024 09:23:18 +0000
Message-ID: <324170.c2211718017@nixpkgs.nixlore.dev>
In-Reply-To: <324170@nixpkgs.nixlore.dev>
References: <324170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324170#issuecomment-2211718017
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think the whole upgrade is suitable for a backport.

There is at least one other breaking change in [the 0.102.0 release](https://github.com/open-telemetry/opentelemetry-collector/releases/tag/v0.102.0) that is not related to the security fix itself.

I will check to backport only the 2 PRs related to the security fix https://github.com/advisories/GHSA-c74f-6mfw-mm4v
