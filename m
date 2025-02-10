From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webpack-cli: 5.1.4 -> 6.0.1
Date: Mon, 10 Feb 2025 19:48:38 +0000
Message-ID: <379373.rc1949784323@nixpkgs.nixlore.dev>
In-Reply-To: <379373.patch.a94dc905b34f@nixpkgs.nixlore.dev>
References: <379373@nixpkgs.nixlore.dev> <379373.patch.a94dc905b34f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379373#discussion_r1949784323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -253,6 +253,8 @@
>  
>  - `zig_0_9` and `zig_0_10` have been removed, you should upgrade to `zig_0_13` (also available as just `zig`), `zig_0_12` or `zig_0_11` instead.
>  
> +- `webpack-cli` was updated to version 6.0.1, which has breaking changes from the previous version 5.1.4. See the [upstream release notes](https://github.com/webpack/webpack-cli/releases/tag/webpack-cli%406.0.0) for details on these changes.

```suggestion
- `webpack-cli` was updated to major release 6, which has breaking changes from the previous version 5.1.4. See the [upstream release notes](https://github.com/webpack/webpack-cli/releases/tag/webpack-cli%406.0.0) for details on these changes.
```
in case we have another update
