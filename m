From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Fri, 11 Jul 2025 13:36:39 +0000
Message-ID: <423835.rc2200772834@nixpkgs.nixlore.dev>
In-Reply-To: <423835.patch.7885b4e30a77@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.patch.7885b4e30a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2200772834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -54,6 +54,10 @@
>  - `gramps` has been updated to 6.0.0
>    Upstream recommends [backing up your Family Trees](https://gramps-project.org/wiki/index.php/Gramps_6.0_Wiki_Manual_-_Manage_Family_Trees#Backing_up_a_Family_Tree) before upgrading.
>  
> +- The `clickhouse` package now track the stable upstream version per [upstream's
> +  recommendation](https://clickhouse.com/docs/faq/operations/production). Users
> +  can continue to use the `clickhouse-lts` package if desired.

```suggestion
- The `clickhouse` package now track the stable upstream version per [upstream's recommendation](https://clickhouse.com/docs/faq/operations/production).
  Users can continue to use the `clickhouse-lts` package if desired.
```
Lets write one sentence per line, so that future editors have it easy.
