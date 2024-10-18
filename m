From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyqt6 (calibre dependency)
Date: Fri, 18 Oct 2024 19:09:10 +0000
Message-ID: <348845.c2423078988@nixpkgs.nixlore.dev>
In-Reply-To: <348845@nixpkgs.nixlore.dev>
References: <348845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348845#issuecomment-2423078988
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding ^: That will not properly work as qt is impure and loading two qt versions usually results in crashes and weird behavior.

Ah, right, thank you, @SuperSandro2000. Qt is impure. For some reason it currently seems to work for me, almost unusual.

> closing because this got fixed in the linked PR on master

Then let's wait until it is in unstable. 🤞🏻🤞🏻
https://nixpk.gs/pr-tracker.html?pr=348697
