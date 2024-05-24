From: "tomaskallup" <tomaskallup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages.typescript-language-server
Date: Fri, 24 May 2024 09:58:04 +0000
Message-ID: <311638.c2129123263@nixpkgs.nixlore.dev>
In-Reply-To: <311638@nixpkgs.nixlore.dev>
References: <311638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311638#issuecomment-2129123263
X-GitHub-Login: tomaskallup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like this problem was related to another issue I had. My nix started failing completely, because of a bug with lqx kernel (https://github.com/NixOS/nix/issues/9725)
