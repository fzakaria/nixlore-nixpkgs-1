From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] google-cloud-bigtable-tool: init at 0.12.0
Date: Fri, 05 Jan 2024 10:08:50 +0000
Message-ID: <261259.c1878423225@nixpkgs.nixlore.dev>
In-Reply-To: <261259@nixpkgs.nixlore.dev>
References: <261259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261259#issuecomment-1878423225
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this one just bit me updating a project.

For future reference renames should be added to the aliases.nix file, ideally with an alias for a while, and then a throw that gives users a real warning not just an undefined variable.
thanks
