From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 2.1.1 -> 3.0.0
Date: Sat, 13 Apr 2024 20:03:01 +0000
Message-ID: <303867.c2053745115@nixpkgs.nixlore.dev>
In-Reply-To: <303867@nixpkgs.nixlore.dev>
References: <303867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303867#issuecomment-2053745115
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui to minimise the additional burden on the Gnome 46 branch and updates, could you please rebase this PR against master and keep it as a draft for now? There's already a few PRs doing the same thing for other gnome-adjacent software that needs gtk/libadwaita updates, and it's probably going to be lower burden for you as we will likely end up doing at least another rebase before we merge.
