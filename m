From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildfly: init 24.0.1
Date: Tue, 11 Feb 2025 18:22:26 +0000
Message-ID: <380385.rc1951362141@nixpkgs.nixlore.dev>
In-Reply-To: <380385.patch.6dec9eee60da@nixpkgs.nixlore.dev>
References: <380385@nixpkgs.nixlore.dev> <380385.patch.6dec9eee60da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380385#discussion_r1951362141
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1633,6 +1633,7 @@
>    ./services/web-servers/unit/default.nix
>    ./services/web-servers/uwsgi.nix
>    ./services/web-servers/varnish/default.nix
> +  ./services/web-servers/wildfly/default.nix

New module deserve a release notes entry.
