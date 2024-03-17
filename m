From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:11:16 +0000
Message-ID: <296581.rc1527463871@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.0aaf0ebea125@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.0aaf0ebea125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527463871
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
> @@ -0,0 +1,178 @@
> [...]
> +
> +def handle_commit(
> +    repo: git.Repo,
> +    rev: git.objects.commit.Commit,
> +    ref_name: str,
> +    ref_type: str,
> +    supported_refs: typing.List[str],
> +    old_versions: dict,

```suggestion
    old_versions: dict[str, str],
```
