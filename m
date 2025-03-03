From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bs-manager: Launches plain white window on unstable
Date: Mon, 03 Mar 2025 12:07:03 +0000
Message-ID: <386591.c2694157796@nixpkgs.nixlore.dev>
In-Reply-To: <386591@nixpkgs.nixlore.dev>
References: <386591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386591#issuecomment-2694157796
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `electron` is `electron_34-bin`.
What I find weird is that if I replace `electron` with `electron_33` (source build), it also shows a blank screen.

I'll do some more experimenting, but I have some ideas.
