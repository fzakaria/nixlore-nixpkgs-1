From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 15:53:05 +0000
Message-ID: <283768.c1914991355@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1914991355
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided to drop `netmaker-full` completely as I'm not sure what was the original intent of bundling it. I can just guess `netclient` was built from `netmaker` repo and made sense to bundle together, but now `netclient` has it's own repo and the bundled CLI is `nmctl` which is better off as an explicit package.

Yes `netmaker` and `netclient` were originally build from one repository. I don't think we need `netmaker-full` anymore
