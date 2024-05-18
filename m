From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Sat, 18 May 2024 20:26:15 +0000
Message-ID: <312187.rc1605892586@nixpkgs.nixlore.dev>
In-Reply-To: <312187.rc1605794455@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.rc1605794455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1605892586
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -138,101 +150,111 @@ in
> [...]
> +        groupdel.rootOK = true;
> +        login = {
> +          startSession = true;
> +          allowNullPassword = true;
> +          showMotd = true;
> +          updateWtmp = true;
> +        };
> +        chpasswd = { rootOK = true; };

SGTM, done.
