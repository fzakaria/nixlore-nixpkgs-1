From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 13:35:55 +0000
Message-ID: <286522.c1973218155@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1973218155
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not really? We can build both variants and let the users choose which to install, as I've done in #292519.

The story is deeper than this, many (sub) input methods (like fcitx5-chinese-addon) also provide plugins for the fcitx5-configtool, they have to be built with the same qt version too. So it's a cascading chain of rebuild. I would rather just break the kde settings panel for fcitx5 (as long as the standalone configtool works) than building everything twice.
