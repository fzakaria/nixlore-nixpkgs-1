From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratovirt: 2.3.0 -> 2.4.0
Date: Wed, 26 Jun 2024 20:57:52 +0000
Message-ID: <322734.rc1655517743@nixpkgs.nixlore.dev>
In-Reply-To: <322734.patch.2b03bd8b8e48@nixpkgs.nixlore.dev>
References: <322734@nixpkgs.nixlore.dev> <322734.patch.2b03bd8b8e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322734#discussion_r1655517743
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/stratovirt/default.nix b/pkgs/applications/virtualization/stratovirt/default.nix
> @@ -6,16 +6,16 @@
> [...]
>    src = fetchgit {
>      url = "https://gitee.com/openeuler/stratovirt.git";
>      rev = "v${version}";
> -    sha256 = "sha256-f5710f7Lz7ul1DYrC0CAfDR+7e1NrE9ESPdB8nlVUKw=";
> +    sha256 = "sha256-1Ex6ahKBoVRikSqrgHGYaBFzWkPFDm8bGVyB7KmO8tI=";
>    };
> -  patches = [ ./micro_vm-allow-SYS_clock_gettime.patch ];
> +  #patches = [ ./micro_vm-allow-SYS_clock_gettime.patch ];

Shouldn't this line be removed?
