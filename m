From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evebox: init at 0.17.2
Date: Sat, 08 Jun 2024 23:51:59 +0000
Message-ID: <313896.rc1632134130@nixpkgs.nixlore.dev>
In-Reply-To: <313896.rc1632050458@nixpkgs.nixlore.dev>
References: <313896@nixpkgs.nixlore.dev> <313896.rc1632050458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313896#discussion_r1632134130
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evebox/package.nix b/pkgs/by-name/ev/evebox/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "jasonish";
> +    repo = "evebox";
> +    rev = version;
> +    hash = "sha256-djL5cdudJNPAWLMQPS2Dkcc9H/gouOuu8evcBDdY9wA=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

Funny, I already had it fixed before... (ofborg already informed me regarding this). I guess I force pushed from a wrong device two days ago... :joy:
