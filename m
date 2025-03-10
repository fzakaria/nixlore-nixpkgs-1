From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: 2.5.4 -> 2.5.5
Date: Mon, 10 Mar 2025 20:42:10 +0000
Message-ID: <357983.rc1987993853@nixpkgs.nixlore.dev>
In-Reply-To: <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
References: <357983@nixpkgs.nixlore.dev> <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357983#discussion_r1987993853
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -1,31 +1,40 @@
> [...]
> -  version = "2.5.4";
> +  version = "2.5.5";
> +  format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "jkwill87";
>      repo = "mnamer";
>      rev = version;

```suggestion
    tag = version;
```
`rev` should only be used for commits
