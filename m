From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby_3_4: 3.4.0.preview2 -> 3.4.1
Date: Wed, 25 Dec 2024 09:44:05 +0000
Message-ID: <368077.c2561756952@nixpkgs.nixlore.dev>
In-Reply-To: <368077@nixpkgs.nixlore.dev>
References: <368077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368077#issuecomment-2561756952
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The result of nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD" is as follows

As a rule of thumb, if you can `nixpkgs-review` a PR, and you do not own a supercomputer, it shouldn't target `staging`. `staging` is for changes which cause a massive amount of rebuilds.
