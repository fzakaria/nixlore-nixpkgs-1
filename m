From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got-unwrapped: init at 0.100; got: wrap got-unwrapped with ssh
Date: Wed, 26 Jun 2024 06:08:37 +0000
Message-ID: <322202.c2190795764@nixpkgs.nixlore.dev>
In-Reply-To: <322202@nixpkgs.nixlore.dev>
References: <322202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322202#issuecomment-2190795764
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's really no reason that they should require users to recompile `got`, just to use another editor. It's a bad design.

`git` does the sensible thing and reads `VISUAL` or `EDITOR` envvars by default.
