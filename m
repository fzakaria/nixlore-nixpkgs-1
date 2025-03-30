From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Sun, 30 Mar 2025 18:02:44 +0000
Message-ID: <387642.rc2020219218@nixpkgs.nixlore.dev>
In-Reply-To: <387642.patch.6f9f9833685a@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev> <387642.patch.6f9f9833685a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#discussion_r2020219218
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -712,7 +699,6 @@ in
>        wantedBy = [ "multi-user.target" ];
>        restartTriggers = [
>          cfg.configFile
> -        modulesDir

So no more automatic restart/reload when the modules change? :/
