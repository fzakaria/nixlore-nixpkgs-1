From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:06:31 +0000
Message-ID: <276866.rc1455805682@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453968377@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453968377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455805682
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +                          description = "Private SSH key used to connect to the server.";
> +                        };
> +                      };
> +                    }
> +                  )
> +                );
> +                default = [ ];
> +                description = "List of repositories to backup to.";

I talked with @piegamesde yesterday, and we concluded that the whole repository options is too confining. His upcoming review will likely touch on this subject as well.
