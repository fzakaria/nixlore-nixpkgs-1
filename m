From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mighty-mike: init at 3.0.2-unstable
Date: Mon, 11 Nov 2024 14:18:11 +0000
Message-ID: <355139.r2427368421@nixpkgs.nixlore.dev>
In-Reply-To: <355139@nixpkgs.nixlore.dev>
References: <355139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355139#pullrequestreview-2427368421
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix in a new commit with the message `maintainers: add <your_handle>`.
It is preferable that this commit is older than the one where you add package.nix.
Also, add `maintainers = with maintainers; [your_handle];` to the `meta` attribute in package.nix.
