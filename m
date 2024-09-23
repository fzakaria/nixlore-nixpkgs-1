From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages: some cleanup
Date: Mon, 23 Sep 2024 19:09:27 +0000
Message-ID: <343309.c2369142462@nixpkgs.nixlore.dev>
In-Reply-To: <343309@nixpkgs.nixlore.dev>
References: <343309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343309#issuecomment-2369142462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will need to point this at staging due to the number of rebuilds. Marked as draft for now.

Removed the installPhase / setup hook commit from here and will move that to a new PR.

Remaining are some small changes, which should be good to merge into master.
