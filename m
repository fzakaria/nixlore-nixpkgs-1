From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Wed, 16 Jul 2025 06:35:32 +0000
Message-ID: <425529.c3077082175@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3077082175
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds for me, however I can't start Pycharm due to some weird internal error:

It seems I am not alone with this issue.
https://github.com/NixOS/nixpkgs/issues/425328#issuecomment-3077051508

> Yep, basically rolling back to how it was makes the JDK usable (aka no changes from this PR at all):

So this is the only working solution for now

Edit: alternative PR with some jdk fix https://github.com/NixOS/nixpkgs/pull/419026
