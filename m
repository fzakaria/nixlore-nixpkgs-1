From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-tasks: 0.6.1 -> 0.8.0
Date: Wed, 08 Jan 2025 08:16:52 +0000
Message-ID: <371811.c2577020564@nixpkgs.nixlore.dev>
In-Reply-To: <371811@nixpkgs.nixlore.dev>
References: <371811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371811#issuecomment-2577020564
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, since @r-ryantm does open PRs to update the package, what does ` passthru.updateScript = nix-update-script { };` bring ?

When an update is detected/requested, the update to the new version can be automated (and thus merged automatically with approval from the package maintainer). 

It also simplifies the update process in the case of a manual update.
