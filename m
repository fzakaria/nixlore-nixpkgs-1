From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sun, 24 Aug 2025 15:25:38 +0000
Message-ID: <403580.c3218187644@nixpkgs.nixlore.dev>
In-Reply-To: <403580@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#issuecomment-3218187644
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to add a nixosTest to verify that the tab completion works? If it is too complicated nevermind, just a suggestion.

Good idea, I just tried it out. The problem is that the test succeeds if run interactively/manually, but I failed to automate it. I uploaded my attempt [here](https://github.com/bmrips/nixpkgs/commit/4d9b758164c78a46d24165dbe8fa8e6c3f3e453a). Do you have any ideas on how to fix it?
