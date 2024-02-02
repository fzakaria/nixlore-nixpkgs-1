From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Fri, 02 Feb 2024 21:22:26 +0000
Message-ID: <285888.c1924718726@nixpkgs.nixlore.dev>
In-Reply-To: <285888@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1924718726
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was a false positive in the `pkgs/by-name` check (notably that's not ofborg). There's already a PR that would fix it: https://github.com/NixOS/nixpkgs/pull/285089

So there's no need to migrate this to `pkgs/by-name`. And indeed I wouldn't recommend it especially because of the complexity with multiple package versions, which `pkgs/by-name` can't deal with yet.
