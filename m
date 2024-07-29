From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tempita: drop nose dependency
Date: Mon, 29 Jul 2024 13:08:49 +0000
Message-ID: <330004.c2255895400@nixpkgs.nixlore.dev>
In-Reply-To: <330004@nixpkgs.nixlore.dev>
References: <330004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330004#issuecomment-2255895400
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has a handful, but ~nobody can use them, because Hydra won’t build insecure packages and anyone who overrides that warning to build an insecure unmaintained web browser engine themselves can just maintain it out-of‐tree if they really want to. They should all be updated or removed, basically (probably removed, since it means nobody has noticed they’re broken or stepped up to maintain them since).

Closing in favour of https://github.com/NixOS/nixpkgs/pull/330855, but thank you!
