From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.61.3 -> 15.66.5
Date: Thu, 12 Jun 2025 15:46:25 +0000
Message-ID: <416153.c2967362769@nixpkgs.nixlore.dev>
In-Reply-To: <416153@nixpkgs.nixlore.dev>
References: <416153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416153#issuecomment-2967362769
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will be resolved soon and I can add the label to both PRs

Perfect, glad I could help out here.

> You'll have to excuse my ignorance, but how were you able to find out that #377171 has not been backported? Is it simply a search or is there a better way to do that?

Please do not excuse yourself, we are all here to learn stuff. Here is what I did:
1. Use search.nixos.org to find out what versions 25.05 and 24.11 have. (I saw a difference)
2. See the history of the derivation (history button at the top right of the file leads to https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/networking/remote/teamviewer/default.nix
3. See that there is one commit (yours) updating from the version 24.11 has to the version 25.05 has. The commit has a link to the PR that merged it, that is the one I linked for you.

There may be more efficient ways to achieve it, but this works out for me.

As a bit of more explanation: 25.05 has the same version as unstable, because the last update was before branch-off so it also went into 25.05.
