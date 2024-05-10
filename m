From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate-bin: init at 0.8.3
Date: Fri, 10 May 2024 11:12:42 +0000
Message-ID: <293256.c2104424014@nixpkgs.nixlore.dev>
In-Reply-To: <293256@nixpkgs.nixlore.dev>
References: <293256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293256#issuecomment-2104424014
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would love to get a review so this can be merged and made available to Devbox users.

I do not think it makes sense to introduce this package as there is already an terramate package which builds from source and should provide binaries through cachenix. I updated the existing package to 0.8.3 in this PR: https://github.com/NixOS/nixpkgs/pull/310559 Please have a look if this solves your problem of an outdated version.
