From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix systemd-ssh changes
Date: Mon, 17 Mar 2025 03:34:53 +0000
Message-ID: <390565.rc1997883999@nixpkgs.nixlore.dev>
In-Reply-To: <390565.patch.4dcde98327cf@nixpkgs.nixlore.dev>
References: <390565@nixpkgs.nixlore.dev> <390565.patch.4dcde98327cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390565#discussion_r1997883999
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -593,7 +593,6 @@ in
>            environment.LD_LIBRARY_PATH = nssModulesPath;
>  
>            serviceConfig = {
> -            Type = "notify";

Pretty sure this was my curiosity leading @NyCodeGHG astray. Sorry!
