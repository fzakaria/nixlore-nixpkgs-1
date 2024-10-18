From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyqt6 (calibre dependency)
Date: Fri, 18 Oct 2024 18:08:49 +0000
Message-ID: <348845.c2422989045@nixpkgs.nixlore.dev>
In-Reply-To: <348845@nixpkgs.nixlore.dev>
References: <348845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348845#issuecomment-2422989045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding ^: That will not properly work as qt is impure and loading two qt versions usually results in crashes and weird behavior.
