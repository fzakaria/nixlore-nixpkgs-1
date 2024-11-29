From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-graph: unstable-23-01-14 -> 0.6.0
Date: Fri, 29 Nov 2024 09:42:17 +0000
Message-ID: <359806.rc1863242142@nixpkgs.nixlore.dev>
In-Reply-To: <359806.patch.d1fc66799f00@nixpkgs.nixlore.dev>
References: <359806@nixpkgs.nixlore.dev> <359806.patch.d1fc66799f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359806#discussion_r1863242142
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
> @@ -6,23 +6,23 @@
> [...]
> +  version = "0.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "mlange-42";
>      repo = pname;
> -    rev = "9bd54eb0aed6f108364bce9ad0bdff12077038fc";
> -    hash = "sha256-tMM/mpt9yzZYSpnOGBuGLM0XTJiiyChfUrERMuyn3mQ=";
> +    rev = "0.6.0";

```suggestion
    rev = "refs/tags/${version}";
```
