From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Mon, 24 Mar 2025 14:14:55 +0000
Message-ID: <390431.rc2010271333@nixpkgs.nixlore.dev>
In-Reply-To: <390431.rc2010256824@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev> <390431.rc2010256824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#discussion_r2010271333
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  meta = {
> +    description = "VM detection library and tool";
> +    homepage = "https://github.com/kernelwernel/VMAware";
> +    changelog = "https://github.com/kernelwernel/VMAware/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      gpl3
> +      mit
> +    ];

I apologize, I somehow missed that the list form of licenses merely indicates _parts_ of the package are under each listed license. So that's appropriate here.
