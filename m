From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: passthrough dconf database for programs
Date: Wed, 27 Nov 2024 17:22:31 +0000
Message-ID: <359595.rc1861028745@nixpkgs.nixlore.dev>
In-Reply-To: <359595.patch.a9309aac7fb9@nixpkgs.nixlore.dev>
References: <359595@nixpkgs.nixlore.dev> <359595.patch.a9309aac7fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359595#discussion_r1861028745
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -96,6 +96,7 @@ let
>        "ssl/certs"
>        "ca-certificates"
>        "pki"
> +      "dconf"

Please rename the commit and also add a comment here that briefly explains why this is necessary. (i.e. "Required for `programs.dconf.profiles.user.databases` to function.").
