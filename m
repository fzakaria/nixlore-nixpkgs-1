From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libe57format: 2.2.0 -> 3.1.1
Date: Sun, 23 Jun 2024 16:15:19 +0000
Message-ID: <321966.rc1650115231@nixpkgs.nixlore.dev>
In-Reply-To: <321966.patch.dbbaf02a9caa@nixpkgs.nixlore.dev>
References: <321966@nixpkgs.nixlore.dev> <321966.patch.dbbaf02a9caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321966#discussion_r1650115231
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -94,6 +94,8 @@
>    for `stateVersion` ≥ 24.11. (It was previously using SQLite for structured
>    data and the filesystem for blobs).
>  
> +- `libe57format` has been updated to `>= 3.0.0`, which which some backward-incompatible API changes. See the [release note](https://github.com/asmaloney/libE57Format/releases/tag/v3.0.0) for more details.

```suggestion
- `libe57format` has been updated to `>= 3.0.0`, which contains some backward-incompatible API changes. See the [release note](https://github.com/asmaloney/libE57Format/releases/tag/v3.0.0) for more details.
```
