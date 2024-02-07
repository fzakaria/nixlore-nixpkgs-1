From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: 1.12.1 -> 1.14.0
Date: Wed, 07 Feb 2024 17:20:40 +0000
Message-ID: <282245.rc1481831784@nixpkgs.nixlore.dev>
In-Reply-To: <282245.patch.397f77dae00c@nixpkgs.nixlore.dev>
References: <282245@nixpkgs.nixlore.dev> <282245.patch.397f77dae00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282245#discussion_r1481831784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -99,6 +99,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    - The bundled Lua was updated to Lua v5.2, which includes breaking changes. See the [Lua manual](https://www.lua.org/manual/5.2/manual.html#8) for more information.
>    - The WebSocket API [was rewritten](https://github.com/MCJack123/craftos2/issues/337), which introduced breaking changes.
>  
> +- The `gtest` package has been updated past v1.13.0, which dropped support for C++11.

I think it would be better to say, which C++ version is now required.
