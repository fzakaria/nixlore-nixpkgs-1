From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Wed, 04 Sep 2024 16:40:40 +0000
Message-ID: <335751.rc1744111819@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742346844@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742346844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1744111819
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/tauri.section.md b/doc/hooks/tauri.section.md
> @@ -0,0 +1,108 @@
> +# cargo-tauri.hook {#tauri-hook}
> +
> +[Tauri](https://tauri.app/) is a framework for building smaller, faster, and
> +more secure desktop applications with a web frontend
> +
> +In Nixpkgs, `cargo-tauri.hook` overrides the default build and install phases.

I have no idea if it's needed or not! Just, it's sitting between build and install, so it seems likely that if the build phase is different, the test-running phase will be also.
