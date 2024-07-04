From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ib-{controller,tws}: mark as broken
Date: Thu, 04 Jul 2024 16:38:00 +0000
Message-ID: <324591.rc1665908044@nixpkgs.nixlore.dev>
In-Reply-To: <324591.patch.a4afd7b04558@nixpkgs.nixlore.dev>
References: <324591@nixpkgs.nixlore.dev> <324591.patch.a4afd7b04558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324591#discussion_r1665908044
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -99,6 +99,10 @@
>    before changing the package to `pkgs.stalwart-mail` in
>    [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package).
>  
> +- Legacy package `ib-tws` can no longer connect to Interactive Brokers, so has

No need to add a release note...
