From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.7.1 -> 3.8.0
Date: Mon, 09 Sep 2024 21:06:11 +0000
Message-ID: <339705.c2339090270@nixpkgs.nixlore.dev>
In-Reply-To: <339705@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705#issuecomment-2339090270
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I see that it's not working for me either...

I found that adding `glib-networking` to `buildInputs` makes it work for me
(it's not used by `autoPatchelfHook`, but `wrapGAppsHook3`)

I'll open a PR
