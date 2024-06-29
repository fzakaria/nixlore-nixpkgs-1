From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Sat, 29 Jun 2024 21:51:23 +0000
Message-ID: <309100.rc1660021460@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1658480463@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1658480463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1660021460
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -328,15 +328,6 @@ let
>          sha512 = "qrXI4+S8W7IF6e1nlDYX2KfdzxGHyAOj5kGvWk+TqBuAnA0rWQ513hJzdviiGpbB5VPnJkEhOVsDets8acKd6w==";
>        };
>      };
> -    "@astrojs/compiler-1.8.2" = {

I removed all of these packages manually, and it changes nothing else in this file, so it shouldn't have any merge conflicts. I'll rebase to current master commit so that there's less chance of such.
