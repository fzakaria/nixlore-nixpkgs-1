From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sun, 07 Jul 2024 18:51:00 +0000
Message-ID: <299309.c2212537238@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2212537238
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hatch01
>
> > Hi, are you using the log.file_path parameter.
> > Because in my installation, setting it to "/var/log/authelia/authelia.log" just make authelia crashing:
>
> The authelia instance `services.authelia.<name>` declares in its systemd settings the state directory `/var/lib/authelia-<name>` (and not `/var/lib/authelia`). Changing the `log.file_path` to point to the correct directory should probably solve your problem.

Sorry I forgot to precise my config : https://github.com/hatch01/server-flake/blob/354a795dff56383e466ee414652a0e2441ccf2f3/apps/authelia.nix
I already set file_path which is the settings which causes the problem.
