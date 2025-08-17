From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsedmarc: correct location of dependency management
Date: Sun, 17 Aug 2025 16:22:40 +0000
Message-ID: <337081.c3194487692@nixpkgs.nixlore.dev>
In-Reply-To: <337081@nixpkgs.nixlore.dev>
References: <337081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337081#issuecomment-3194487692
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think this PR is the right place to introduce new dependency management; I’m just trying to change *where* that happens, so that both the application and module will benefit from it.
