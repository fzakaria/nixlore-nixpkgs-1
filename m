From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.0.6 -> 10.1.0
Date: Sat, 27 Jan 2024 22:35:44 +0000
Message-ID: <284123.c1913355176@nixpkgs.nixlore.dev>
In-Reply-To: <284123@nixpkgs.nixlore.dev>
References: <284123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284123#issuecomment-1913355176
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> N-M libraries

not sure what those are. but  for as long as anything uses store path its unavoidable.

and using store paths is the whole point of nix, so that this precise version of NetworkManager was built/tested with that precise version of dhcpcd
