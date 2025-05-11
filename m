From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: forgejo 10.x (for upgrading from gitea)
Date: Sun, 11 May 2025 12:32:40 +0000
Message-ID: <405960.c2869827547@nixpkgs.nixlore.dev>
In-Reply-To: <405960@nixpkgs.nixlore.dev>
References: <405960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405960#issuecomment-2869827547
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am intending to add some extra docs about these version boundaries, especially the upper bound of `1.22` for Gitea (https://forgejo.org/2024-12-gitea-compatibility/). But Gitea has already reached `1.23.7` on master, so basically, if I mention that "migration from Gitea version *1.23* or higher is unsupported" it will render the migration guide useless since users on unstable are likely already running Gitea `1.23.x`. Any idea on how to handle this? Should the migration guide get removed? Should we contact forgejo maintainers?
