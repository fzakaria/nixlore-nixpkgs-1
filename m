From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Mon, 17 Jun 2024 14:02:27 +0000
Message-ID: <320189.r2123002909@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#pullrequestreview-2123002909
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably also want to look at other packages built with python and the nixpkgs manual; if dmt-core is not used for its modules, then [buildPythonApplication](https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function) would be preferable (and note some of the other guidelines mentioned in the manual)
