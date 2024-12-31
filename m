From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: bind /etc/dconf
Date: Tue, 31 Dec 2024 20:07:40 +0000
Message-ID: <369279.rc1900253623@nixpkgs.nixlore.dev>
In-Reply-To: <369279.rc1900237893@nixpkgs.nixlore.dev>
References: <369279@nixpkgs.nixlore.dev> <369279.rc1900237893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369279#discussion_r1900253623
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -124,6 +124,8 @@ let
>          "ssl/certs"
>          "ca-certificates"
>          "pki"
> +        # Custom dconf profiles
> +        "dconf/profile"

Good point, maybe the whole dconf directory should be mounted? I'm not aware of anything that could be in the directoy that shouldnt be mounted.
