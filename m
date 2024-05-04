From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: move to pkgs/by-name
Date: Sat, 04 May 2024 17:30:23 +0000
Message-ID: <309074.c2094318763@nixpkgs.nixlore.dev>
In-Reply-To: <309074@nixpkgs.nixlore.dev>
References: <309074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309074#issuecomment-2094318763
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil    I kinda get the CI error but not sure how to fix it ? `nextpnrWithGui =  libsForQt5.callPackage ./../by-name ` exists already. Was it merged before the CI check maybe ?
