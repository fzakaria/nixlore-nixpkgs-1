From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atlassian-{bamboo,confluence,crowd,jira}: rm techknowlogick from maintainers for atlassian packages, nixfmt, move to pkgs/by-name
Date: Sat, 02 Nov 2024 19:59:52 +0000
Message-ID: <353049.c2453111817@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049#issuecomment-2453111817
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Since our packaged versions aren’t the latest releases and seem legally dubious to deploy for users that were previously on the server licence, there’s no real upgrade path for those users, and clearly even if there are any Nix‐using enterprises running the data centre version they’re not putting any resources into maintaining it in Nixpkgs, I think we should move forward with dropping these for 24.11.

@tomodachi94 Are you up for handling that?
