From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.resession-nvim: init at 2024-08-16
Date: Thu, 03 Oct 2024 09:18:18 +0000
Message-ID: <342170.r2345077382@nixpkgs.nixlore.dev>
In-Reply-To: <342170@nixpkgs.nixlore.dev>
References: <342170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342170#pullrequestreview-2345077382
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Merge conflicts are because you added a plugin to the end of the file, just put it somewhere in the middle. The order doesn't matter so much, as it is broken anyway. Though you have to fix those conflicts so it would be possible to merge this

But other than that, LGTM

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
