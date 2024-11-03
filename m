From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persepolis: 4.0.1 -> 5.0.1
Date: Sun, 03 Nov 2024 12:22:36 +0000
Message-ID: <347117.rc1826970142@nixpkgs.nixlore.dev>
In-Reply-To: <347117.patch.9a2dbfc20945@nixpkgs.nixlore.dev>
References: <347117@nixpkgs.nixlore.dev> <347117.patch.9a2dbfc20945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347117#discussion_r1826970142
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/persepolis/package.nix b/pkgs/by-name/pe/persepolis/package.nix
> @@ -12,49 +11,36 @@
> [...]
>    format = "other";
>  
>    src = fetchFromGitHub {
>      owner = "persepolisdm";
>      repo = "persepolis";
> -    rev = "57dc9d438bb3f126070a17c7a3677c45ea4dd332";
> -    hash = "sha256-7OXAITFQJ2/aY0QmqlAo7if7cY7+T3j6PUjfJJV8Z2Q=";
> +    rev = "1e46168c7352b42976e97504cf5c10e7942cd3fa";

```suggestion
    rev = "refs/tags/${version}";
```
