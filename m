From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: Add darwin SystemConfiguration
Date: Tue, 09 Jan 2024 21:10:24 +0000
Message-ID: <279771.c1883797408@nixpkgs.nixlore.dev>
In-Reply-To: <279771@nixpkgs.nixlore.dev>
References: <279771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279771#issuecomment-1883797408
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy hmm, doesn't github have a "squash merge" option where you can just set the commit message when you merge it?

formatting of commit messages is what triggers CI to run the correct build jobs, we want to know that CI passed before merging.

All requirements are outlined in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
