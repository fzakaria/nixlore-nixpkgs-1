From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 07:53:24 +0000
Message-ID: <302688.rc1562172167@nixpkgs.nixlore.dev>
In-Reply-To: <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1562172167
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11519,12 +11519,21 @@ with pkgs;
>      etcDir = "/etc/ssh";
>    };
>  
> +  opensshWithKerberos = openssh.override {

Should this binary be covered by a testcase in `nixos/tests/openssh.nix`?
