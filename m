From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db-rest: 6.0.3 -> 6.0.4
Date: Tue, 30 Jan 2024 11:15:37 +0000
Message-ID: <284787.rc1471035446@nixpkgs.nixlore.dev>
In-Reply-To: <284787.patch.8f1f595778a4@nixpkgs.nixlore.dev>
References: <284787@nixpkgs.nixlore.dev> <284787.patch.8f1f595778a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284787#discussion_r1471035446
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/db-rest/default.nix b/pkgs/servers/db-rest/default.nix
> @@ -7,15 +7,15 @@
> [...]
>      owner = "derhuerst";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-kHT8/8ivqcP6YRBvkZ4jpJ/xBMM1PddLgV1Z/MFmSTM=";
> +    hash = "sha256-guiAtPOvU/yqspq+G+mTSIFqBp6Kl0JZBPfjPC+ZM1g=";
>    };
>  
>    patches = [

nvm, we can remove this patch now
