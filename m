From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@commitlint/config-conventional: drop
Date: Mon, 30 Dec 2024 02:34:49 +0000
Message-ID: <365679.rc1899243778@nixpkgs.nixlore.dev>
In-Reply-To: <365679.patch.7d0d02fc3b5e@nixpkgs.nixlore.dev>
References: <365679@nixpkgs.nixlore.dev> <365679.patch.7d0d02fc3b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365679#discussion_r1899243778
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -76,6 +76,8 @@
>  
>  - `zammad` has had its support for MySQL removed, since it was never working correctly and is now deprecated upstream. Check the [migration guide](https://docs.zammad.org/en/latest/appendix/migrate-to-postgresql.html) for how to convert your database to PostgreSQL.
>  
> +- `nodePackages."@commitlint/config-conventional"` has been removed, as it is a library, and your JS project should depend on it instead.

```suggestion
- `nodePackages."@commitlint/config-conventional"` has been removed, as it is a library and projects should vendor it instead.
```
