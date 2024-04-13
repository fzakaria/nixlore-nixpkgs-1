From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: add update script
Date: Sat, 13 Apr 2024 19:40:22 +0000
Message-ID: <303885.c2053740835@nixpkgs.nixlore.dev>
In-Reply-To: <303885@nixpkgs.nixlore.dev>
References: <303885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303885#issuecomment-2053740835
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because GitHub imposes a limit on API requests, it's good practice to add GITHUB_TOKEN to API requests. See:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/fluxcd/update.sh#L10
