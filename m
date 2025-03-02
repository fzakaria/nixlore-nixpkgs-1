From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium(browser): init at 130.0.6723.174
Date: Sun, 02 Mar 2025 13:43:21 +0000
Message-ID: <386370.c2692740207@nixpkgs.nixlore.dev>
In-Reply-To: <386370@nixpkgs.nixlore.dev>
References: <386370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386370#issuecomment-2692740207
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if Thorium is not always up-to-date, marking it insecure forces users to acknowledge the risks.
If someone still wants to use it, they must explicitly allow it (export NIXPKGS_ALLOW_INSECURE=1). This keeps the repository transparent, rather than forcing people to fetch untracked binaries manually.
