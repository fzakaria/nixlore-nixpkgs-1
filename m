From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Thu, 14 Aug 2025 15:43:44 +0000
Message-ID: <425219.c3188923384@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3188923384
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already have a fix for `ki`, so it shouldn't be a blocker.

> I think the remaining unknowns for me are macOS and arm64.

Don't know if this is still the case, but Anki is marked broken for Darwin. That could be why `anki-sync-server` is failing there.
