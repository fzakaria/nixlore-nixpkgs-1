From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Deadlock when building
Date: Mon, 16 Jun 2025 19:53:43 +0000
Message-ID: <417303.c2977919425@nixpkgs.nixlore.dev>
In-Reply-To: <417303@nixpkgs.nixlore.dev>
References: <417303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417303#issuecomment-2977919425
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this whole problem was probably caused by https://github.com/NixOS/nixpkgs/pull/415977, because before that the evaluation step would be printed to stdout and it wouldn't few that nothing was happening.

I think I will just revert that PR.
