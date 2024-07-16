From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] themechanger: 0.11.1 -> 0.12.0
Date: Tue, 16 Jul 2024 19:21:58 +0000
Message-ID: <327666.rc1679959461@nixpkgs.nixlore.dev>
In-Reply-To: <327666.patch.397fd60d3710@nixpkgs.nixlore.dev>
References: <327666@nixpkgs.nixlore.dev> <327666.patch.397fd60d3710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327666#discussion_r1679959461
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themechanger/default.nix b/pkgs/applications/misc/themechanger/default.nix
> @@ -15,14 +15,14 @@
> [...]
>    format = "other";
>  
>    src = fetchFromGitHub {
>      owner = "ALEX11BR";
>      repo = "ThemeChanger";
>      rev = "v${version}";
> -    sha256 = "sha256-zSbh+mqCKquOyQASwVUW6hghmUc37nTuoa8pWCHM/a8=";
> +    sha256 = "sha256-/quCi2srn9XlhJQKYNkOaZDHTwdciB9SAlF/RML0q+M=";

```suggestion
    hash = "sha256-/quCi2srn9XlhJQKYNkOaZDHTwdciB9SAlF/RML0q+M=";
```
