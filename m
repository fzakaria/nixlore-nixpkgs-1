From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: Update openssh option in docs
Date: Mon, 06 Jan 2025 18:04:44 +0000
Message-ID: <371398.rc1904471932@nixpkgs.nixlore.dev>
In-Reply-To: <371398.rc1904459824@nixpkgs.nixlore.dev>
References: <371398@nixpkgs.nixlore.dev> <371398.rc1904459824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371398#discussion_r1904471932
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -326,7 +326,7 @@ in
>  
>            NixOS comes with a default `sshd` jail;
>            for it to work well,
> -          {option}`services.openssh.logLevel` should be set to
> +          {option}`services.openssh.settings.LogLevel` should be set to

same thing in the description of `services.fail2ban.enable`
