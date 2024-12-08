From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 05:07:55 +0000
Message-ID: <362278.rc1874615521@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1874614367@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1874614367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874615521
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget-to-nix/nuget-to-nix.sh b/pkgs/by-name/nu/nuget-to-nix/nuget-to-nix.sh
> @@ -8,101 +9,59 @@ export PATH="@binPath@:$PATH"
> [...]
> -  cd ..
> +    echo '})'
>  done
> 
> -cat << EOL
> +cat <<EOL
>  ]
>  EOL

90% sure `echo ']'` does the same thing :thinking:
