From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at 0.14.171
Date: Fri, 22 Dec 2023 11:34:21 +0000
Message-ID: <275556.rc1434982428@nixpkgs.nixlore.dev>
In-Reply-To: <275556.patch.b706fece0120@nixpkgs.nixlore.dev>
References: <275556@nixpkgs.nixlore.dev> <275556.patch.b706fece0120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275556#discussion_r1434982428
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      command = "tigerbeetle version";
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    homepage = "https://tigerbeetle.com/";
> +    description = "The distributed financial transactions database designed for mission critical safety and performance.";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
description must be short and not end with any punctuation. something like "distributed financial transaction database" seems ample to me. there is a `longDescription` field to add more stuff.
