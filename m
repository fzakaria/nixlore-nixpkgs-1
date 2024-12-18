From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Wed, 18 Dec 2024 21:22:46 +0000
Message-ID: <332319.rc1890853477@nixpkgs.nixlore.dev>
In-Reply-To: <332319.rc1890762214@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev> <332319.rc1890762214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#discussion_r1890853477
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -581,7 +591,7 @@ in {
>              default = "";
>              example = ''
>                # To add excluded paths at runtime
> -              extraCreateArgs="$extraCreateArgs --exclude /some/path"

Agreed.
