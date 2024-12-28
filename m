From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Sat, 28 Dec 2024 20:32:40 +0000
Message-ID: <368376.c2564431424@nixpkgs.nixlore.dev>
In-Reply-To: <368376@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#issuecomment-2564431424
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC the ltfat package was broken on all platforms only when you actually try to run a `octave.withPackages (ps: [ ps.ltfat ])`

I didn't remember correctly, and the issue I was thinking about was [the issue fixed by this PR](https://github.com/NixOS/nixpkgs/issues/368187), but rather:

- https://github.com/NixOS/nixpkgs/issues/328389
