From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] validator-nu: 22.9.29 -> 23.4.11-unstable-2023-12-18
Date: Tue, 12 Mar 2024 06:42:10 +0000
Message-ID: <294774.rc1520929260@nixpkgs.nixlore.dev>
In-Reply-To: <294774.rc1518969636@nixpkgs.nixlore.dev>
References: <294774@nixpkgs.nixlore.dev> <294774.rc1518969636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294774#discussion_r1520929260
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/validator-nu/default.nix b/pkgs/tools/text/validator-nu/default.nix
> @@ -10,14 +10,14 @@
> [...]
> -  version = "22.9.29";
> +  version = "2023-12-18";
>  
>    src = fetchFromGitHub {
>      owner = "validator";
>      repo = "validator";
> -    rev = version;
> +    rev = "73b1d25b011dab2e12cdabdefeebfe3c1a2af3cd";

I changed the commit, thanks very much for catching that. It's really too bad GitHub shows commits in the wrong order.
