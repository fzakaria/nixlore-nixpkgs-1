From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sat, 10 Jan 2026 03:51:42 +0000
Message-ID: <424188.rc2678290163@nixpkgs.nixlore.dev>
In-Reply-To: <424188.rc2443370766@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.rc2443370766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2678290163
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rustical.nix b/nixos/tests/rustical.nix
> @@ -0,0 +1,20 @@
> +{ ... }:
> +{
> +  name = "rustical";

Should I do that in a separate PR?
