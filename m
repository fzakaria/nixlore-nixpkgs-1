From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Missing runtime dependencies for gitwatch
Date: Thu, 16 Jan 2025 17:20:45 +0000
Message-ID: <374317.c2596292930@nixpkgs.nixlore.dev>
In-Reply-To: <374317@nixpkgs.nixlore.dev>
References: <374317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374317#issuecomment-2596292930
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



I am not sure what you are doing tbh, I would do the following on your side
1. Update the fork to be a synced master (not having any changes)
2. git switch -c update-gitwatch-dependencies
3. Apply your changes
4. Do a commit thats message applies to the contribution guidelines (something like `gitwatch: add gnuset, gnugrep and coreutils as runtimeDependencies` )
5. Push the branch 
6. Purpose a Merge from your branch to master
7. Add the label "backport release-24.11" on the PR

That should result on a okay'ish PR
