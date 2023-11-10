From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.9.0 -> 8.10.0
Date: Fri, 10 Nov 2023 17:26:23 +0000
Message-ID: <264773.c1806136469@nixpkgs.nixlore.dev>
In-Reply-To: <264773@nixpkgs.nixlore.dev>
References: <264773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264773#issuecomment-1806136469
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry 

> That was intended, packages are moving to pkgs/by-name and if it breaks darwin then that is an apple fanboy problem.

Lots of packages aren't moving to `by-name` yet, because it isn't technically feasible yet. Having a strong opinion on proprietary software stacks is totally fine, but going out of your way to break it some more is not really helpful.

Please make sure to give reviewers the common courtesy of addressing their concerns before going for the merge. We are all working on nixpkgs together and none of us require that additional friction in our lives.
