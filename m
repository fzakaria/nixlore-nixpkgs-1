From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/greetd: move to submodules for multiple VTs
Date: Wed, 16 Apr 2025 17:06:09 +0000
Message-ID: <399218.c2810195226@nixpkgs.nixlore.dev>
In-Reply-To: <399218@nixpkgs.nixlore.dev>
References: <399218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399218#issuecomment-2810195226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no point in running getty and greetd simultaneously if greetd is required for its features and getty doesn't offer anything on its own.
