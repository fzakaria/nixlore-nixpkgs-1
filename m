From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Sat, 23 May 2026 13:56:50 +0000
Message-ID: <382309.rc3292880981@nixpkgs.nixlore.dev>
In-Reply-To: <382309.rc2003574647@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev> <382309.rc2003574647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309#discussion_r3292880981
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1081,6 +1081,11 @@ lib.mapAttrs mkLicense ({
>      fullName = "PHP License v3.01";
>    };
>  
> +  polyFormShield = {
> +    fullName = "PolyForm Shield License 1.0.0";
> +    free = false;

Looking at the repo, it looks like the changed the license anyway. I'm going to update it, when it finally works... https://github.com/netboxlabs/netbox-branching?tab=License-1-ov-file#readme
