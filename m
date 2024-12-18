From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Wed, 18 Dec 2024 19:51:22 +0000
Message-ID: <332319.rc1890762214@nixpkgs.nixlore.dev>
In-Reply-To: <332319.patch.8592569c8064@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev> <332319.patch.8592569c8064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#discussion_r1890762214
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -581,7 +591,7 @@ in {
>              default = "";
>              example = ''
>                # To add excluded paths at runtime
> -              extraCreateArgs="$extraCreateArgs --exclude /some/path"

as you had to change the example, it means that it's a breaking change worthy of a mentions in release notes, probably
