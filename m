From: "mailbun" <mailbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin (Plasma 6) cannot compress files using context menu
Date: Mon, 06 May 2024 10:52:36 +0000
Message-ID: <308540.c2095733816@nixpkgs.nixlore.dev>
In-Reply-To: <308540@nixpkgs.nixlore.dev>
References: <308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308540#issuecomment-2095733816
X-GitHub-Login: mailbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ark` was added to my `environment.systemPackages`, but it was `ark` without either `libsForQt5` or `kdePackages`. Maybe it defaults to qt5 version?

I will rebuild and check with `kdePackages` and report back if it solves it.
