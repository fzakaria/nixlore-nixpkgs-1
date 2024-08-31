From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-studio: init at 0.1.27
Date: Sat, 31 Aug 2024 23:45:17 +0000
Message-ID: <338029.rc1739935117@nixpkgs.nixlore.dev>
In-Reply-To: <338029.patch.e04a3c35c7a6@nixpkgs.nixlore.dev>
References: <338029@nixpkgs.nixlore.dev> <338029.patch.e04a3c35c7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338029#discussion_r1739935117
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-studio/package.nix b/pkgs/by-name/sq/sql-studio/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +let
> +  pname = "sql-studio";
> +  version = "0.1.27";
> +
> +  src = fetchFromGitHub {
> +    owner = "frectonz";
> +    repo = pname;

```suggestion
    repo = "sql-studio";
```

See https://github.com/NixOS/nixpkgs/issues/277994
