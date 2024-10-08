From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 15:02:29 +0000
Message-ID: <346680.rc1792053321@nixpkgs.nixlore.dev>
In-Reply-To: <346680.patch.b8c086008602@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.patch.b8c086008602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1792053321
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6467,6 +6467,17 @@ with pkgs;
>  
>    libskk = callPackage ../development/libraries/libskk { };
>  
> +  mozc-ut = mozc.override { dictionaries = [

If `fcitx-mozc-ut` is a separate file in `pkgs/by-name`, I think `mozc-ut` should be a separate file too.
