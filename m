From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: fix darwin
Date: Sat, 11 Jan 2025 21:14:15 +0000
Message-ID: <371275.c2585425523@nixpkgs.nixlore.dev>
In-Reply-To: <371275@nixpkgs.nixlore.dev>
References: <371275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371275#issuecomment-2585425523
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can it be some weird Rosetta quirk that causes the segfault on `x86_64-darwin`?

Maybe. It's best if you report the failures upstream, but anyway, we can totally disable those tests on `[x86_64-]darwin`.
