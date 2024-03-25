From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-ld-rs: init at 2024-03-23
Date: Mon, 25 Mar 2024 13:52:14 +0000
Message-ID: <298607.c2018055488@nixpkgs.nixlore.dev>
In-Reply-To: <298607@nixpkgs.nixlore.dev>
References: <298607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298607#issuecomment-2018055488
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this would be a good point to also rework baseLibraries, so that any addition to it does not overwrite all default entries. https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/programs/nix-ld.nix#L19C3-L19C17

Maybe they could be exposed as a readable option? Because there are cases where you want to override the default list. Anyway I find this is an orthogonal problem to the current PR, but keep the feedback in mind.
