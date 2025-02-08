From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Sat, 08 Feb 2025 01:24:51 +0000
Message-ID: <380249.c2644407890@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2644407890
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I've tried rebasing this over the latest commits on master and it seems like it broke due to a Prisma version mismatch (I was testing with 6.0.1 and now it's at 6.3.0). Umami is still at 5.22.0 in the latest version, but the dev branch is already targeting 6.1.0, which hopefully is compatible.

I'll investigate further tomorrow, so I won't push the rebase now.
