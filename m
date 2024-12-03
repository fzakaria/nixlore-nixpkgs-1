From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Sync module defaults with upstream
Date: Tue, 03 Dec 2024 15:09:05 +0000
Message-ID: <361191.rc1867907318@nixpkgs.nixlore.dev>
In-Reply-To: <361191.patch.12c3e679d6e3@nixpkgs.nixlore.dev>
References: <361191@nixpkgs.nixlore.dev> <361191.patch.12c3e679d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361191#discussion_r1867907318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -227,7 +227,7 @@ in
>  
>      nssmdns6 = lib.mkOption {
>        type = lib.types.bool;
> -      default = false;
> +      default = true;

```suggestion
      default = false;
```

see description
