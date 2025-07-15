From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: adjust pnpm.fetchDeps parameter order
Date: Tue, 15 Jul 2025 13:10:45 +0000
Message-ID: <425149.c3073540076@nixpkgs.nixlore.dev>
In-Reply-To: <425149@nixpkgs.nixlore.dev>
References: <425149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425149#issuecomment-3073540076
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reorganized commits to make this easier to backport. The first commit only changes the documentation, the second does the treewide change (which won't be backported) and the last commit adds fetcherVersion to passthru for future update tooling.
