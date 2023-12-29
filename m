From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-openbangla-keyboard: fix runtime crash
Date: Fri, 29 Dec 2023 03:23:10 +0000
Message-ID: <276968.c1871700299@nixpkgs.nixlore.dev>
In-Reply-To: <276968@nixpkgs.nixlore.dev>
References: <276968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276968#issuecomment-1871700299
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching. I've tested fcitx5 at runtime without the `substituteInPlace` and don't see any crashes. Are you able to test on the ibus side to ensure there's no regressions?
