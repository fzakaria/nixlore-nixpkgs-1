From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynvml: remove dependency on cudatoolkit
Date: Mon, 04 Mar 2024 04:51:49 +0000
Message-ID: <293036.c1975721310@nixpkgs.nixlore.dev>
In-Reply-To: <293036@nixpkgs.nixlore.dev>
References: <293036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293036#issuecomment-1975721310
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the problem is that tests are not enabled and `pythonImportsCheck` is not sufficient to detect the dependency.
