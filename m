From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isa-l: 2.31.0-unstable-2024-04-25 -> 2.31.1
Date: Wed, 08 Jan 2025 17:29:15 +0000
Message-ID: <371486.c2578230817@nixpkgs.nixlore.dev>
In-Reply-To: <371486@nixpkgs.nixlore.dev>
References: <371486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371486#issuecomment-2578230817
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failures should be investigated.

I am pretty sure that they are not regressions. Also this PR fixes currently broken packages on `darwin`, so it is a net gain anyway.
I would argue for merging this PR and tackling failures in a follow up one.
