From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/web-apps/miniflux: fix permissions for PostgreSQL 15
Date: Thu, 09 Nov 2023 22:16:33 +0000
Message-ID: <266511.c1804769891@nixpkgs.nixlore.dev>
In-Reply-To: <266511@nixpkgs.nixlore.dev>
References: <266511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266511#issuecomment-1804769891
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not the safest way to fix the issue. I think `gitea` has a better fix already merged (can't link it as I'm on mobile).

@ambroisie Thank you so much for the feedback! I'll look into all those resources. 

This is my first major PR to `nixpkgs`, and maybe I opened the PR too soon, since this was still very much WIP. So I'm sorry if I wasted any of your time -- I'll implement those suggestions and confirm all the tests pass before marking as ready for review.
