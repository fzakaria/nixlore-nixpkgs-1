From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Sat, 12 Oct 2024 21:21:23 +0000
Message-ID: <335653.c2408703415@nixpkgs.nixlore.dev>
In-Reply-To: <335653@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#issuecomment-2408703415
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That and maybe some hardening.

I was just looking through the PR as it is right now, and the implementation I wrote will also not handle updates, since it will copy the directory from the store only the first time the module is run.
