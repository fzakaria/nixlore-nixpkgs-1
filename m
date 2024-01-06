From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx.virtualHosts with forceSSL=true are open to a (minor) host-injection attack
Date: Sat, 06 Jan 2024 02:30:30 +0000
Message-ID: <277271.c1879503980@nixpkgs.nixlore.dev>
In-Reply-To: <277271@nixpkgs.nixlore.dev>
References: <277271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277271#issuecomment-1879503980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a module at https://github.com/SuperSandro2000/nixos-modules/blob/master/modules/nginx.nix#L175-L179 which is very similar to the config you linked and fixes this issue.
