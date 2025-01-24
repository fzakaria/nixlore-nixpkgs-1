From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: nixfmt tree
Date: Fri, 24 Jan 2025 05:06:26 +0000
Message-ID: <376179.c2611609364@nixpkgs.nixlore.dev>
In-Reply-To: <376179@nixpkgs.nixlore.dev>
References: <376179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376179#issuecomment-2611609364
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add this to `.git-blame-ignore-revs` to not break `git blame`. Note that at least one significant change to the formatting is planned and there will be a treewide within the next month or two that formats these anyway (that will modify them regardless due to the planned change) so it may be best just to wait.
