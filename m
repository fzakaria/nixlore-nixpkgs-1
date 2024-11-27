From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-classic: Stop using the hackage package
Date: Wed, 27 Nov 2024 08:06:46 +0000
Message-ID: <359388.c2503186162@nixpkgs.nixlore.dev>
In-Reply-To: <359388@nixpkgs.nixlore.dev>
References: <359388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359388#issuecomment-2503186162
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is neccessary. Hackage is append only. nixfmt can never be removed there. I see no reason not to fetch the old version from there.

Or is the maintainer team planning to release updates for the classic version?
