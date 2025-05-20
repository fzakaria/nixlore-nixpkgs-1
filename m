From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: 1.6.2 -> 1.7.1
Date: Tue, 20 May 2025 22:45:39 +0000
Message-ID: <409212.c2895995750@nixpkgs.nixlore.dev>
In-Reply-To: <409212@nixpkgs.nixlore.dev>
References: <409212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409212#issuecomment-2895995750
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn I'll look at this in more details later, but this seems good.

Out of curiosity, is there now a standard across nixpkgs for `finalAttrs` vs `rec`? Or similarly for not having `with lib` on meta?
