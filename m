From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 23 Dec 2023 22:12:16 +0000
Message-ID: <270727.rc1435720652@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1435650894@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1435650894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1435720652
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/perlless.section.md b/nixos/doc/manual/configuration/profiles/perlless.section.md
> @@ -0,0 +1,11 @@
> +# Perlless {#sec-perlless}
> +
> +::: {.warning}
> +If you enable this profile, you will NOT be able to switch to a new

Right now, the only thing you can do is replace the entire system from "outside" the running system. This could be accomplished via partition based A/B updates (e.g. via systemd-sysupdate) or by copying Nix store paths.
