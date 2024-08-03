From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add pbsbot
Date: Sat, 03 Aug 2024 23:44:01 +0000
Message-ID: <332098.c2267201453@nixpkgs.nixlore.dev>
In-Reply-To: <332098@nixpkgs.nixlore.dev>
References: <332098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332098#issuecomment-2267201453
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you could just inline `{ github = …; githubId = …; }` into `team-list.nix` to avoid adding it to the main maintainers list? I don’t know if that’d work with the automation or not.
