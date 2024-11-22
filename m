From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu-ti: platform changes
Date: Fri, 22 Nov 2024 14:25:52 +0000
Message-ID: <356874.c2493885624@nixpkgs.nixlore.dev>
In-Reply-To: <356874@nixpkgs.nixlore.dev>
References: <356874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356874#issuecomment-2493885624
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should add aarch64-linux, but mark every other architecture as broken for now. I don't know exactly when CEmu would support Qt6.8, but I suspect it won't support Qt 6.8 for a few months.
