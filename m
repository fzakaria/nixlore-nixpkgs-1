From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Mon, 14 Apr 2025 00:56:46 +0000
Message-ID: <386857.c2800234175@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2800234175
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I havent done it yet, but im gonna send a PR to upstream to fix that mod installation bug cause I think I have it figured out now. as for this PR, could you edit the description to remove those TODOs and include "Closes #393255" once I've made that PR and updated the source link here?

Also you can remove the regen-lockfile patch from the PR as its no longer needed and we really dont want to commit that to main

I've been rather busy with university so haven't gotten round to fixing these last little bits sorry
