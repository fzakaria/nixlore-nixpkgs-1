From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python313Packages.rich: 13.9.4 -> 14.0.0"
Date: Wed, 23 Apr 2025 21:43:27 +0000
Message-ID: <400983.c2825564396@nixpkgs.nixlore.dev>
In-Reply-To: <400983@nixpkgs.nixlore.dev>
References: <400983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400983#issuecomment-2825564396
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or just use `pythonRelaxDeps` on `woob`? Or does it require additional code changes?

I was not aware this was a feature, thanks for pointing it out! Yes, adding `rich` to the `pythonRelaxDeps` list does fix the `woob` build.
