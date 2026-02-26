From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware: baseImageSize -> virtualisation.diskSize
Date: Thu, 26 Feb 2026 20:12:46 +0000
Message-ID: <381216.rc2861084297@nixpkgs.nixlore.dev>
In-Reply-To: <381216.patch.4de5af6fb688@nixpkgs.nixlore.dev>
References: <381216@nixpkgs.nixlore.dev> <381216.patch.4de5af6fb688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381216#discussion_r2861084297
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-image.nix b/nixos/modules/virtualisation/vmware-image.nix
> @@ -23,7 +23,6 @@ in
>      (lib.mkRenamedOptionModuleWith {
>        sinceRelease = 2505;
>        from = [
> -        "virtualisation"

Good catch, thanks!
