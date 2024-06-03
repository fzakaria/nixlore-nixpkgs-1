From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Mon, 03 Jun 2024 11:34:28 +0000
Message-ID: <277626.rc1624267486@nixpkgs.nixlore.dev>
In-Reply-To: <277626.patch.bd6966bc4a56@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev> <277626.patch.bd6966bc4a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#discussion_r1624267486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -47,6 +47,20 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `himalaya` was updated to v1.0.0-beta, which introduces breaking changes. Check out the [release note](https://github.com/soywod/himalaya/releases/tag/v1.0.0-beta) for details.
>  
> +- `security.pam.enableSSHAgentAuth` was replaced by the `sshAgentAuth` attrset, and **only**

This should use the renamed option which I think got dropped below and was at some point later re-added #316884
