From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Wed, 15 Jan 2025 21:38:18 +0000
Message-ID: <373576.rc1917368271@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1915683042@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1915683042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1917368271
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -44,6 +83,15 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.settings ? ApiKey -> false;

done
