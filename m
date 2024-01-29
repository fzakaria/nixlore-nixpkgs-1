From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Mon, 29 Jan 2024 16:05:12 +0000
Message-ID: <279716.c1915022974@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#issuecomment-1915022974
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also unsure whether we still need to use `lib.mdDoc` (maybe for backporting? I will have to check).

I would also argue that `with lib;` over the whole file is over-reaching. I'd be fine with using it in the `options = ...` block though.
