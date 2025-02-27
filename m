From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Thu, 27 Feb 2025 14:44:10 +0000
Message-ID: <379095.rc1973722897@nixpkgs.nixlore.dev>
In-Reply-To: <379095.patch.930539872994@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev> <379095.patch.930539872994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#discussion_r1973722897
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +    src = fetchgit {
> +      url = "https://aur.archlinux.org/wemeet-bin.git";
> +      rev = "8f03fbc4d5ae263ed7e670473886cfa1c146aecc";
> +      hash = "sha256-ExzLCIoLu4KxaoeWNhMXixdlDTIwuPiYZkO+XVK8X10=";
> +    };
> +
> +    dontWrapQtApps = true;

Same as above. I didn't see qt here.
