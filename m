From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] pcloud: use patchelfUnstable
Date: Thu, 10 Apr 2025 18:13:24 +0000
Message-ID: <397744.c2794741670@nixpkgs.nixlore.dev>
In-Reply-To: <397744@nixpkgs.nixlore.dev>
References: <397744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397744#issuecomment-2794741670
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure `patchelfUnstable` will need to be upgraded in 24.11, as the current stable version doesn't have https://github.com/NixOS/patchelf/pull/544.
