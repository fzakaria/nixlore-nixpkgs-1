From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarsnapper: Adopt, modernize, and update 0.4 -> 0.5
Date: Sat, 27 Jan 2024 18:24:53 +0000
Message-ID: <281675.rc1468546579@nixpkgs.nixlore.dev>
In-Reply-To: <281675.patch.093f6333b666@nixpkgs.nixlore.dev>
References: <281675@nixpkgs.nixlore.dev> <281675.patch.093f6333b666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281675#discussion_r1468546579
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/default.nix b/pkgs/tools/backup/tarsnapper/default.nix
> @@ -1,49 +1,58 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "miracle2k";
>      repo = pname;
>      rev = version;
> -    sha256 = "03db49188f4v1946c8mqqj30ah10x68hbg3a58js0syai32v12pm";
> +    sha256 = "sha256-5i9eum9hbh6VFhvEIDq5Uapy6JtIbf9jZHhRYZVoC1w=";

```suggestion
    hash = "sha256-5i9eum9hbh6VFhvEIDq5Uapy6JtIbf9jZHhRYZVoC1w=";
```
hash is the more modern thing to use
