From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@commitlint/config-conventional: drop
Date: Mon, 30 Dec 2024 03:07:57 +0000
Message-ID: <365679.rc1899250198@nixpkgs.nixlore.dev>
In-Reply-To: <365679.rc1899243778@nixpkgs.nixlore.dev>
References: <365679@nixpkgs.nixlore.dev> <365679.rc1899243778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365679#discussion_r1899250198
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -76,6 +76,8 @@
>  
>  - `zammad` has had its support for MySQL removed, since it was never working correctly and is now deprecated upstream. Check the [migration guide](https://docs.zammad.org/en/latest/appendix/migrate-to-postgresql.html) for how to convert your database to PostgreSQL.
>  
> +- `nodePackages."@commitlint/config-conventional"` has been removed, as it is a library, and your JS project should depend on it instead.

Well, we're not talking about vendoring, but about depending on it(with npm, pnpm, etc) in this case, so I think "depend on" should be used, unless there's a term that would make more sense than either.
