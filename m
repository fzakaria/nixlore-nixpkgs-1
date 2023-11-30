From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Thu, 30 Nov 2023 22:44:45 +0000
Message-ID: <262133.rc1411376392@nixpkgs.nixlore.dev>
In-Reply-To: <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1411376392
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -1,33 +1,41 @@
> [...]
> -  ###### implementation
> -
> -  config = mkIf (cfg.screenrc != "") {
> -    environment.etc.screenrc.text = cfg.screenrc;
> -
> -    environment.systemPackages = [ pkgs.screen ];
> +  config = {
> +    # TODO: Added in 23.11, remove before 24.05

```suggestion
    # TODO: Added in 24.05, remove before 24.11
```
