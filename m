From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 13:18:43 +0000
Message-ID: <309573.rc1598464643@nixpkgs.nixlore.dev>
In-Reply-To: <309573.rc1597781541@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.rc1597781541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1598464643
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +      {
> +        name = "jemalloc";
> +        sha256 = "sha256-KyLoWzUsffVQukCKQiUeUejf+myRqi4ftIBKsxf/vKA=";
> +      })
> +  ];
> +in
> +stdenv.mkDerivation rec {
> +  pname = "wazuh-agent-build";

The package in this PR only builds Wazuh agent so it should probably remain `wazuh-agent-build` although it's possible this could be a boilerplate for Wazuh manager in the future.
