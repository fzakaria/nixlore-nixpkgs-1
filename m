From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.4.0 -> 11.5.0
Date: Sun, 18 Aug 2024 07:52:03 +0000
Message-ID: <328380.c2295165413@nixpkgs.nixlore.dev>
In-Reply-To: <328380@nixpkgs.nixlore.dev>
References: <328380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328380#issuecomment-2295165413
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the `pkgs.gcc11` for darwin is broken by this PR.
The darwin test seems to be failing.
