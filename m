From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Fri, 31 May 2024 21:05:44 +0000
Message-ID: <316248.rc1622949798@nixpkgs.nixlore.dev>
In-Reply-To: <316248.rc1622933270@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.rc1622933270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1622949798
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
> @@ -0,0 +1,89 @@
> +{ config
> +, lib
> +, pkgs
> +, ...

I see it being used in other services too: [ollama](https://github.com/NixOS/nixpkgs/blob/95b54cc906c5daab07fa5e730505b447265751c1/nixos/modules/services/misc/ollama.nix#L1), [ananicy](https://github.com/NixOS/nixpkgs/blob/95b54cc906c5daab07fa5e730505b447265751c1/nixos/modules/services/misc/ananicy.nix#L1). If I don’t, I get `error: function 'anonymous lambda' called with unexpected argument…`
