From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.cord-nvim: move to separate folder; vimPlugins.cord-nvim: 0-unstable-2024-09-26 -> 0-unstable-2024-12-17
Date: Fri, 20 Dec 2024 15:08:49 +0000
Message-ID: <366715.c2557187347@nixpkgs.nixlore.dev>
In-Reply-To: <366715@nixpkgs.nixlore.dev>
References: <366715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366715#issuecomment-2557187347
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this could use `unstableGitUpdater` ?

No, I've been replacing unstableGitUpdater with nix-update-script wherever I see it. I have seen unstableGitUpdater fail too often where nix-update-script works fine.
