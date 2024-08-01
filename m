From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add nginx.virtualHost option
Date: Thu, 01 Aug 2024 21:48:50 +0000
Message-ID: <331618.c2264070077@nixpkgs.nixlore.dev>
In-Reply-To: <331618@nixpkgs.nixlore.dev>
References: <331618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331618#issuecomment-2264070077
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really beneficial to duplicate the nginx config in every module, rather than using e.g. `config.services.nextcloud.hostName` if you really want to avoid errors?
