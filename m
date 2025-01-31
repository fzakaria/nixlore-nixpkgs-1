From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-linux: rename to wasistlos
Date: Fri, 31 Jan 2025 17:00:38 +0000
Message-ID: <377990.rc1937616223@nixpkgs.nixlore.dev>
In-Reply-To: <377990.rc1937608532@nixpkgs.nixlore.dev>
References: <377990@nixpkgs.nixlore.dev> <377990.rc1937608532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377990#discussion_r1937616223
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1497,6 +1497,7 @@ mapAliases {
>    webkitgtk = lib.warnOnInstantiate "Explicitly set the ABI version of 'webkitgtk'" webkitgtk_4_0;
>    webmetro = throw "'webmetro' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
>    wg-bond = throw "'wg-bond' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
> +  whatsapp-for-linux = throw "'whatsapp-for-linux' has been renamed to/replaced by 'wasistlos'"; # Added 2025-01-30

I couldn't find the exact documentation on that. Could you give me more information on how this is handled and when the aliases are to be changed to `throw`?
