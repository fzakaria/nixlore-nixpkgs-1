From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profile/all-hardware: remove simplefb
Date: Mon, 25 Mar 2024 05:01:38 +0000
Message-ID: <298663.rc1537058631@nixpkgs.nixlore.dev>
In-Reply-To: <298663.rc1537001548@nixpkgs.nixlore.dev>
References: <298663@nixpkgs.nixlore.dev> <298663.rc1537001548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298663#discussion_r1537058631
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
> @@ -58,15 +58,7 @@ in
>        # Hyper-V support.
>        "hv_storvsc"
>      ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch [
> -      # Most of the following falls into two categories:
> -      #  - early KMS / early display
> -      #  - early storage (e.g. USB) support
> -

That comment got copy/pasted into every branch for some reason, I just removed the extra copy.
