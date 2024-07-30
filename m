From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Tue, 30 Jul 2024 14:55:25 +0000
Message-ID: <326947.c2258555972@nixpkgs.nixlore.dev>
In-Reply-To: <326947@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#issuecomment-2258555972
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two possibilities for moving this forward:

1. We fix all issues with the current script (usage of non-stable releases, nix not being included in the nix-shell, ???)
2. We revert this MR and use a newer version of `nc4nix` which should've fixed the issue which preceded this PR

I would prefer the second option, since it places less maintenance burden on us. What are your thoughts on this?
