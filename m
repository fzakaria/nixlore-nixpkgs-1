From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 19:44:34 +0000
Message-ID: <386514.rc2072074966@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2071818580@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2071818580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2072074966
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -282,7 +287,7 @@ async def commit_changes(
>          # Git can only handle a single index operation at a time
>          async with merge_lock:
>              await check_subprocess_output("git", "add", *change["files"], cwd=worktree)
> -            commit_message = "{attrPath}: {oldVersion} -> {newVersion}".format(**change)
> +            commit_message = "{attrPath}: {oldVersion} → {newVersion}".format(**change)

This will need to be removed before merging https://github.com/NixOS/nixpkgs/pull/224746
