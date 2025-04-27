From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy-extensions: 1.0.0 -> 1.1.0
Date: Sun, 27 Apr 2025 10:09:18 +0000
Message-ID: <402240.c2833367502@nixpkgs.nixlore.dev>
In-Reply-To: <402240@nixpkgs.nixlore.dev>
References: <402240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402240#issuecomment-2833367502
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of the python 2 list, nothing looks immediately broken by this - however, python 2 hypothesis and dependents seem broken because of enum version requirements. So it seems that "important list of python 2 things" is already half dead... `mypy` should be fine then.
