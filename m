From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 16 Dec 2024 15:05:22 +0000
Message-ID: <362278.rc1886977978@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1886968140@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1886968140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1886977978
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
> @@ -0,0 +1,119 @@
> [...]
> +            echo '  }'
> +            first=false
> +        done
> +        cd ..
> +    done
> +
> +    echo ']'
> +) | jq .

No idea, here I'm only using it to format the JSON and it doesn't seem to reorder the object properties so it should be good enough for our use case I think.
