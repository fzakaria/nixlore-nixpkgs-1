From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:16:28 +0000
Message-ID: <275539.rc1446678541@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446678541
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs b/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs
> @@ -22,27 +23,41 @@ impl Nixpkgs {
> [...]
>              }),
>          )
>      }
>  }
>  
> -/// The ratchet value for a single package in `pkgs/by-name`
> -pub struct Package {
> +/// The ratchet value for a single attribute

This name is super general; I mildly prefer "Package" and I'm interested in what motivated the switch.
