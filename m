From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Mon, 17 Jun 2024 11:33:57 +0000
Message-ID: <320189.r2122665263@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#pullrequestreview-2122665263
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Basically what `@`fsnkty said. Just writing text here to suite GHs requirement to give a reason to "Request Changes".

I will also repeat the review related bullet points here, that I gave you in the discord this morning:

1. Not like that! Please take a look at the contribution guidelines. (linked by `@`fsnkty)
2. Don't use overlays
3. Don't reimport nixpkgs
4. Don't provide a shell
5. prefer `pkgs/by-name`
6. unless this is really a python package, then use `pythonPackages`
7. remember to add yourself to the `maintainers.nix` file if you haven't already

I also removed Sandro, as I do not think that they will say anything different in the current state of the PR
