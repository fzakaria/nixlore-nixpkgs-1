From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: Dont add samba a second time to environment.systemPackages
Date: Sat, 09 Mar 2024 23:39:01 +0000
Message-ID: <294584.r1926340040@nixpkgs.nixlore.dev>
In-Reply-To: <294584@nixpkgs.nixlore.dev>
References: <294584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294584#pullrequestreview-1926340040
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good change! This also ensures that the value of `config.services.samba.package` is actually respected.

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
