From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsarctl: 4.1.0-SNAPSHOT -> 4.0.4.3
Date: Sun, 16 Mar 2025 12:40:15 +0000
Message-ID: <386353.rc1997580552@nixpkgs.nixlore.dev>
In-Reply-To: <386353.patch.ed2c4d5a34eb@nixpkgs.nixlore.dev>
References: <386353@nixpkgs.nixlore.dev> <386353.patch.ed2c4d5a34eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386353#discussion_r1997580552
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsarctl/package.nix b/pkgs/by-name/pu/pulsarctl/package.nix
> @@ -11,13 +11,13 @@
> [...]
>      owner = "streamnative";
>      repo = "pulsarctl";
>      rev = "v${version}";
> -    hash = "sha256-/4JSSYd18hEHUOiay3y74VHBY3ql6aqAK4aWDJaqwCU=";
> +    hash = "sha256-XxO1IEdzLHbHiCaYJ9TkzgzP0mxDizvIiRg5SFYT5Cw=";
>    };
>  
>    vendorHash = "sha256-wNUTJn7Ar+GlePEhdr6xeolAiltJdAoIs5o5uDo8Ibs=";

vendor hash not updated - is that expected?
