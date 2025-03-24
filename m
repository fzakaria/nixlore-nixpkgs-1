From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Mon, 24 Mar 2025 07:16:23 +0000
Message-ID: <386857.c2747106056@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2747106056
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be ideal if the upstream repo regenerated their lockfile so that I don't have to add 30000 extra lines to nixpkgs just for a patch file. (That many is unacceptable IMO)

I wanted to open an issue on the upstream repo asking for them to do the regeneration, but I forgot to do so.

(Note: it would be better if we found a way to add the integrity fields to the lockfile without having to completely regenerate it, but I don't know how to do that)
