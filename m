From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] toml11: 3.7.1 -> 4.2.0
Date: Thu, 15 Aug 2024 22:03:01 +0000
Message-ID: <331649.rc1719056035@nixpkgs.nixlore.dev>
In-Reply-To: <331649.patch.9ef696dc5327@nixpkgs.nixlore.dev>
References: <331649@nixpkgs.nixlore.dev> <331649.patch.9ef696dc5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331649#discussion_r1719056035
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
> @@ -1,25 +1,37 @@
> [...]
> +  version = "4.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "ToruNiina";
>      repo = "toml11";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-HnhXBvIjo1JXhp+hUQvjs83t5IBVbNN6o3ZGhB4WESQ=";
> +    hash = "sha256-ONNlCJqtCAME6cWbvLnghymUbyh40Jw7ot7j3zvJeOQ=";

```suggestion
    hash = "sha256-NUuEgTpq86rDcsQnpG0IsSmgLT0cXhd1y32gT57QPAw=";
```
