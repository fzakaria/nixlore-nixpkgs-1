From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pythonefl: use pyproject = true, enable tests, disable for python 3.13
Date: Tue, 20 May 2025 11:09:32 +0000
Message-ID: <408186.c2893942581@nixpkgs.nixlore.dev>
In-Reply-To: <408186@nixpkgs.nixlore.dev>
References: <408186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408186#issuecomment-2893942581
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right. I usually just use `python3.pkgs` (python312Packages) while testing stuff, but I usually name my commits using the latest `python*Packages` available, so that the CI can catch issues like this.

I updated the commit messages to use python312, and marked the package as disabled on python 3.13+.
