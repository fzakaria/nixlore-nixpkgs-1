From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: fix x86_64-darwin build
Date: Mon, 12 Feb 2024 12:30:22 +0000
Message-ID: <283514.c1938590921@nixpkgs.nixlore.dev>
In-Reply-To: <283514@nixpkgs.nixlore.dev>
References: <283514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283514#issuecomment-1938590921
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest commit tested. Works.

Compared to the last code review, the following has changed:
* disabled two tests on Darwin that would not succeed in the sandbox
* have the Darwin build somewhat respect the `withGUI` option (previously ignored on Darwin)
* rolled all changes into one commit
