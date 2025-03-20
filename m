From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Thu, 20 Mar 2025 14:48:18 +0000
Message-ID: <382309.rc2005821140@nixpkgs.nixlore.dev>
In-Reply-To: <382309.rc2003574647@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev> <382309.rc2003574647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309#discussion_r2005821140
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

I can add https://polyformproject.org/wp-content/uploads/2020/06/PolyForm-Shield-1.0.0.txt
