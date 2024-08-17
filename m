From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objdiff: init at 2.0.0
Date: Sat, 17 Aug 2024 22:57:10 +0000
Message-ID: <335478.rc1720846597@nixpkgs.nixlore.dev>
In-Reply-To: <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
References: <335478@nixpkgs.nixlore.dev> <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335478#discussion_r1720846597
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objdiff/package.nix b/pkgs/by-name/ob/objdiff/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  env = {
> +    VERGEN_GIT_BRANCH = "master";
> +    VERGEN_GIT_SHA = commit;
> +    GIT_COMMIT_SHA = commit;
> +  };
> +
> +  meta = {
> +    description = "A local diffing tool for decompilation projects";

```suggestion
    description = "local diffing tool for decompilation projects";
```
