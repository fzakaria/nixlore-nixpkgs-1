From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: improve error message on invalid grammarPlugins
Date: Mon, 18 Nov 2024 20:30:23 +0000
Message-ID: <357062.c2484066666@nixpkgs.nixlore.dev>
In-Reply-To: <357062@nixpkgs.nixlore.dev>
References: <357062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357062#issuecomment-2484066666
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem. Confusing error messages are a common complaint so it seemed like a good addition

Honestly thank PerchunPak because the fix to the grammars is a big relief. I no longer need to sloppily hotfix them in nixCats anymore just to make sure some of them dont throw random errors

Least I could do was fix the neorg overlay and add the message XD I was there when he was writing it so I figured I would be a good person to do so.
