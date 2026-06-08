From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Mon, 08 Jun 2026 07:21:49 +0000
Message-ID: <422093.rc3371419908@nixpkgs.nixlore.dev>
In-Reply-To: <422093.patch.69e0aad72ca0@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.patch.69e0aad72ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r3371419908
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -32,6 +32,8 @@
>  
>  - [tlsrpt-reporter], an application suite to generate and deliver TLSRPT reports. Available as [services.tlsrpt](#opt-services.tlsrpt.enable).
>  
> +- [Backrest](https://github.com/garethgeorge/backrest), a web UI and orchestrator for restic backup. Available as [services.backrest](#opt-services.backrest.enable).

Should now be in 26.05. (New modules are allowed to be backported)
