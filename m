From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocqPackages.parseque init at 0.3.0
Date: Mon, 30 Jun 2025 06:34:26 +0000
Message-ID: <420742.c3017967435@nixpkgs.nixlore.dev>
In-Reply-To: <420742@nixpkgs.nixlore.dev>
References: <420742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420742#issuecomment-3017967435
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we'll have to maintain it until a significant part of packages are in rocqPackages. We are clearly not there yet.

Note that your current solution is making two separate packages in rocqPackages and coqPackages. To avoid duplication and further maintenance, you may want the latter to just be a compatibility wrapper for the former when Coq >= 9.
