From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Thu, 24 Oct 2024 14:13:40 +0000
Message-ID: <333837.c2435414294@nixpkgs.nixlore.dev>
In-Reply-To: <333837@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#issuecomment-2435414294
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we not add a boolean input to the dmenu-rs expression to indicate whether we want plugins or not, have it default to false, and then add a line to all-packages.nix to define the version with plugins enabled?

It seems a bit excessive to have the cargo lock file in the repo twice. And we probably want to update them together anyway.
