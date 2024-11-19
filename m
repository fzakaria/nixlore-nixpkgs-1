From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Tue, 19 Nov 2024 05:47:12 +0000
Message-ID: <356385.c2484759777@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2484759777
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could add a temporary commit on top of the PR that increases the retry count, like shown before.
And then use nixpkgs-review rev HEAD
