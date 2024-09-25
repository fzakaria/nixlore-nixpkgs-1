From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Wed, 25 Sep 2024 20:26:43 +0000
Message-ID: <343383.c2375187579@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2375187579
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev OK then this should work, let me know. I just updated the PR to remove the ```playwright-driver``` steps from the update script of the python package. Now the python package would update itself only and the main package will do the same. Since the two packages are released in sync by Microsoft this should trigger both update scripts to run in nix for each package independently.
