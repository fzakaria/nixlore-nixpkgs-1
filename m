From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.8.2 -> 0.9.1, libaom: remove butteraugli support
Date: Wed, 24 Jan 2024 04:50:34 +0000
Message-ID: <282472.rc1464304320@nixpkgs.nixlore.dev>
In-Reply-To: <282472.patch.15a8cd49df44@nixpkgs.nixlore.dev>
References: <282472@nixpkgs.nixlore.dev> <282472.patch.15a8cd49df44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282472#discussion_r1464304320
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -204,6 +204,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    `globalRedirect` can now have redirect codes other than 301 through
>    `redirectCode`.
>  
> +- `libjxl` 0.9.0 dropped support for the butteraugli API. You will no longer be able to set `enableButteraugli` on `libaom`.

I think it would be useful to add a link of some sort to this line. Maybe something like this?

```suggestion
- `libjxl` 0.9.0 [dropped support for the butteraugli API](https://github.com/libjxl/libjxl/pull/2576). You will no longer be able to set `enableButteraugli` on `libaom`.
```
