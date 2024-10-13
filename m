From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 8.0.3 -> 9.0.0
Date: Sun, 13 Oct 2024 20:33:57 +0000
Message-ID: <346873.rc1798556598@nixpkgs.nixlore.dev>
In-Reply-To: <346873.patch.ec4f809cd5c7@nixpkgs.nixlore.dev>
References: <346873@nixpkgs.nixlore.dev> <346873.patch.ec4f809cd5c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346873#discussion_r1798556598
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -42,6 +42,8 @@
>    Users can use it by `services.displayManager.ly.enable` and config it by
>    `services.displayManager.ly.settings` to generate `/etc/ly/config.ini`
>  
> +- `forgejo` has been upgraded to version 9.0, see the [release notes](https://codeberg.org/forgejo/forgejo/milestone/7235).

I lean towards moving that release note entry out of the "_Highlights_" section into the "_Backward Incompatibilities_" further down below where we already have two entries for Forgejo.
So all of them are side by side.

Well and jumping from v7 (`forgejo` in `24.05`) to v9 are technically two major updates with breakages.

But let me know what you think -- open to discuss :)

We could also use that opportunity to mention `forgejo-lts` somewhere. Which is something we wanted to do a while ago but postponed so far.
