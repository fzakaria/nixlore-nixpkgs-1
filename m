From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sat, 15 Jun 2024 01:33:22 +0000
Message-ID: <315409.rc1640580328@nixpkgs.nixlore.dev>
In-Reply-To: <315409.rc1640538726@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.rc1640538726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1640580328
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +, cmake
> +, ninja
> +, pkg-config
> +, alsa-lib
> +, avahi
> +, bluez
> +, boost185
> +# , faust

hmm this was in the previous PR i sourced the package.nix from. This is an optional feature which apparently doesn't work yet in nix.
