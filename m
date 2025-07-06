From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-statuses: init at 0.3.1
Date: Sun, 06 Jul 2025 09:26:16 +0000
Message-ID: <422885.rc2188129498@nixpkgs.nixlore.dev>
In-Reply-To: <422885.patch.07b4778c42d7@nixpkgs.nixlore.dev>
References: <422885@nixpkgs.nixlore.dev> <422885.patch.07b4778c42d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422885#discussion_r2188129498
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-statuses/package.nix b/pkgs/by-name/gi/git-statuses/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "--skip=tests::gitinfo_test::test_get_branch_name_detached_head"
> +    "--skip=tests::gitinfo_test::test_get_total_commits_multiple"
> +  ];
> +
> +  meta = {
> +    description = "Command-line tool to display the status of multiple Git repositories in a clear, tabular format";
> +    homepage = "https://github.com/bircni/git-statuses";
> +    changelog = "https://github.com/bircni/git-statuses/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/bircni/git-statuses/blob/${finalAttrs.version}/CHANGELOG.md";
```
