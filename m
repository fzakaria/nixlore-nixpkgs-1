From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.swoole: 5.0.3 -> 5.1.2
Date: Mon, 18 Dec 2023 11:38:39 +0000
Message-ID: <275176.r1786708924@nixpkgs.nixlore.dev>
In-Reply-To: <275176@nixpkgs.nixlore.dev>
References: <275176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275176#pullrequestreview-1786708924
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your first contribution, very very much appreciated!!!

Things left to do in here:

1. rewrite your commit log and make it match the pull request title
2. remove the `sha256` attribute and replace it with `hash`
3. make sure this PR only has 1 single commit

To compute the new hash, you can do locally: `nix build .#phpExtensions.swoole.src -L` 

Feel free to ask for help if needed!
