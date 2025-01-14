From: "Aylur" <Aylur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Tue, 14 Jan 2025 14:57:24 +0000
Message-ID: <373562.rc1914975896@nixpkgs.nixlore.dev>
In-Reply-To: <373562.rc1914408392@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.rc1914408392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1914975896
X-GitHub-Login: Aylur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -212,6 +212,8 @@
>    [v1.7.0](https://github.com/jtroo/kanata/releases/tag/v1.7.0)
>    for more information.
>  
> +- `ags` was updated to v2, which is brand new project with different goals. If you still need v1, use `ags_1`.

Yes, ags_1 was rewritten from scratch in Vala and C so it can be used outside of JS/TS. It was split into multiple libraries under the Astal name. ags_2 is a CLI that provides the same workflow as ags_1 so that users can jump right into it and "write a config" instead of setting up an typescript with Astal project themselves. Its basically a wrapper around esbuild. It still has the same goal as v1 though, which is to make writing widgets on WMs accessible.

I would prefer v2 to be `ags` and v1 to be `ags_1` if I have a say in it.
