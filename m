From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Wed, 02 Jul 2025 18:49:16 +0000
Message-ID: <420675.c3028989787@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3028989787
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why, because in theory these plugins can get updated seamlessly by r-ryantm and maintainers wouldn't need to do a lot about it except test and merge the bot PR. Currently I don't see any plugin that has `unstableGitUpdater` or `nix-update-script` with `--version=branch`, so as far as existing plugins are concerned this is a non-issue.
