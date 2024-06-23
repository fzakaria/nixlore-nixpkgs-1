From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: 1.30.1 -> 1.49.1
Date: Sun, 23 Jun 2024 14:04:07 +0000
Message-ID: <308415.rc1650083485@nixpkgs.nixlore.dev>
In-Reply-To: <308415.patch.248925b8c86c@nixpkgs.nixlore.dev>
References: <308415@nixpkgs.nixlore.dev> <308415.patch.248925b8c86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308415#discussion_r1650083485
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/router/default.nix b/pkgs/servers/http/router/default.nix
> @@ -10,16 +10,16 @@
> [...]
> +  version = "1.45.1";
>  
>    src = fetchFromGitHub {
>      owner = "apollographql";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-mQtIjfXDcEy5HfZbWauL0NQLPneGq9EJt/yB8zMuhSU=";
> +    sha256 = "sha256-GmSQyFVaCfx2keaFgqtI0iFUvYoH3KQzyQCRzE0D920=";

```suggestion
    hash = "sha256-GmSQyFVaCfx2keaFgqtI0iFUvYoH3KQzyQCRzE0D920=";
```
