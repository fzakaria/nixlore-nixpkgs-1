From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add tag `nomysql` and `nopgx` to match upstream
Date: Tue, 29 Oct 2024 13:43:35 +0000
Message-ID: <352068.r2401936814@nixpkgs.nixlore.dev>
In-Reply-To: <352068@nixpkgs.nixlore.dev>
References: <352068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352068#pullrequestreview-2401936814
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is on my radar.

But I'd rather wait with this until `2.9.0` is released and then sync the tags as part of the version bump.

If you want this now, you can easily override and extend the flags using `.overrideAttrs` as usual.
Let me know if you need help with that, assuming you want even want that.
