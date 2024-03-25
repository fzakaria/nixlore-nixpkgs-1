From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Mon, 25 Mar 2024 11:46:05 +0000
Message-ID: <292025.rc1537459300@nixpkgs.nixlore.dev>
In-Reply-To: <292025.rc1537457729@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.rc1537457729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1537459300
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -98,6 +98,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [Nginx virtual hosts](#opt-services.nginx.virtualHosts) using `forceSSL` or
>    `globalRedirect` can now have redirect codes other than 301 through
> +
> +- `bacula` now allows to configure `TLS` for encrypted communication.
> +

Oh haven't noticed that will make a PR to fix this
