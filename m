From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.2.3
Date: Mon, 21 Apr 2025 13:42:05 +0000
Message-ID: <399386.c2818434871@nixpkgs.nixlore.dev>
In-Reply-To: <399386@nixpkgs.nixlore.dev>
References: <399386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399386#issuecomment-2818434871
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for starters I would inspect the source repo and see if that replacement was necessary anymore, and if not remove the respective `--replace-fail` call and see if hydra passes.

Here is the failure: https://github.com/NixOS/nixpkgs/pull/399386/checks?check_run_id=40819008623
