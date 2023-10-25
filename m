From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Wed, 25 Oct 2023 07:34:55 +0000
Message-ID: <263295.rc1371284048@nixpkgs.nixlore.dev>
In-Reply-To: <263295.patch.3080344bf32a@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev> <263295.patch.3080344bf32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#discussion_r1371284048
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -142,7 +108,7 @@ in
>  
>    config = {
>  
> -    environment.systemPackages = requiredPackages ++ config.environment.defaultPackages;
> +    environment.systemPackages = requiredPackages;

I'm not sure whether `requiredPackages` can/should be inlined here.
