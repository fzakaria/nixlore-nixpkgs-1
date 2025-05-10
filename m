From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepcb: 1.2.0 -> 1.3.0
Date: Sat, 10 May 2025 20:13:32 +0000
Message-ID: <405549.rc2083281867@nixpkgs.nixlore.dev>
In-Reply-To: <405549.patch.ca8d3ffa1ae2@nixpkgs.nixlore.dev>
References: <405549@nixpkgs.nixlore.dev> <405549.patch.ca8d3ffa1ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405549#discussion_r2083281867
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "1.3.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = version;
> -    hash = "sha256-/Hw7ZTv2CbDcKuyI27wC46IxCcTnrXDS/Mf7csUTc7w=";
> +    hash = "sha256-DUC07FcXujrrkxcMqbpZbpw9emJZfXfU606J1JEKJKg=";

This hash is incorrect -- should be `sha256-J4y0ikZNuOguN9msmEQzgcY0/REnOEOoDkY/ga+Cfd8=`
