From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 17:17:42 +0000
Message-ID: <276866.rc1459382084@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459382084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +                description = "Command used for getting the backup data.";
> +              };
> +
> +              key = mkOption {
> +                type = nullOr path;
> +                default = null;
> +                description = "Path to the key that will be used to encrypt the data.";
> +              };

Plausible references:
- https://bupstash.io/doc/guides/Secure%20Offline%20Keys.html
- https://bupstash.io/doc/man/bupstash-new-key.html
- https://bupstash.io/doc/man/bupstash-new-sub-key.html
