From: "OluchiTheAnalyst" <OluchiTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Fix outdated references in the NixOS manual
Date: Sun, 23 Mar 2025 15:17:07 +0000
Message-ID: <391626.rc2009142918@nixpkgs.nixlore.dev>
In-Reply-To: <391626.rc2008965360@nixpkgs.nixlore.dev>
References: <391626@nixpkgs.nixlore.dev> <391626.rc2008965360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391626#discussion_r2009142918
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixpkgs b/nixpkgs
> @@ -0,0 +1 @@
> +Subproject commit b64ec1944ea40d9f3920f938e17ed39a9978c6c7

@fricklerhandwerk Fixed! I removed the unintended submodule change. Thanks for catching that! Let me know if anything else needs adjustment
