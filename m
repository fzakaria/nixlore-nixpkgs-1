From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Mon, 25 Mar 2024 11:44:36 +0000
Message-ID: <292025.rc1537457729@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.ad2f55dc4e95@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.ad2f55dc4e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1537457729
X-GitHub-Login: dblsaiko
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

I just noticed this was placed in the middle of another release notes entry.
