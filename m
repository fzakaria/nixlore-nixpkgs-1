From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Wed, 04 Sep 2024 21:21:50 +0000
Message-ID: <339136.c2330169456@nixpkgs.nixlore.dev>
In-Reply-To: <339136@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#issuecomment-2330169456
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I figured out what you meant. Does ofborg not recognize the `python3Packages.xxx` format?

Right, hence the note here to explicitly specify the version:
https://github.com/NixOS/nixpkgs/blob/105030f1b542eb3b353f027f53c2dc4a0d1f4618/doc/languages-frameworks/python.section.md?plain=1#L2020-L2023
