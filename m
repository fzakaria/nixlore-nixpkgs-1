From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Wed, 15 Jan 2025 15:43:30 +0000
Message-ID: <319150.c2593268381@nixpkgs.nixlore.dev>
In-Reply-To: <319150@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#issuecomment-2593268381
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's bash/zsh completion, I would try to understand how to make them work.

Add `installShellCompletion --cmd Skyscraper --bash supplementary/bash-completion/Skyscraper.bash` to postInstall.
Add `--zsh ..../Skyscraper.bash` if it also works for zsh.
