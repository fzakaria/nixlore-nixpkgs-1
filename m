From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_15: 15.4.21 -> 15.4.22, teleport_16: 16.4.6 -> 16.4.8, teleport_17: init at 17.0.1
Date: Fri, 22 Nov 2024 14:23:47 +0000
Message-ID: <358048.rc1853992896@nixpkgs.nixlore.dev>
In-Reply-To: <358048.patch.9fc98068e914@nixpkgs.nixlore.dev>
References: <358048@nixpkgs.nixlore.dev> <358048.patch.9fc98068e914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358048#discussion_r1853992896
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -3,6 +3,7 @@ let
>    f = args: rec {
>      teleport_15 = import ./15 args;
>      teleport_16 = import ./16 args;
> +    teleport_17 = import ./17 args;
>      teleport = teleport_16;

Let's make 17 the default, and add an entry to 25.05 release notes similar to this:

https://github.com/NixOS/nixpkgs/blob/695022dedc3d712e662acb73ad0f6b4daa284323/nixos/doc/manual/release-notes/rl-2411.section.md#L462-L464
