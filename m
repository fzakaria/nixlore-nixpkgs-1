From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zf: format, update
Date: Sat, 07 Dec 2024 02:39:05 +0000
Message-ID: <349644.rc1874223976@nixpkgs.nixlore.dev>
In-Reply-To: <349644.patch.bcd5b037fd51@nixpkgs.nixlore.dev>
References: <349644@nixpkgs.nixlore.dev> <349644.patch.bcd5b037fd51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349644#discussion_r1874223976
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -69,6 +69,9 @@
>    add `vimPlugins.notmuch-vim` to your (Neo)vim configuration if you want the
>    vim plugin.
>  
> +- `zf` no longer does unicode normaliztion of the input and no longer supports terminal escape sequences in the `ZF_PROMPT` env variable.

Non-blocking: Linking to the changelog is typical.

```suggestion
- `zf` was [updated to 0.10.2](https://github.com/natecraddock/zf/releases/tag/0.10.0), which included breaking changes. `zf` no longer does Unicode normalization of the input and no longer supports terminal escape sequences in the `ZF_PROMPT` environment variable.
```
