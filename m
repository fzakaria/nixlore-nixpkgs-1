From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr10plus_tool: init at 1.6.0
Date: Thu, 05 Sep 2024 12:41:18 +0000
Message-ID: <339715.rc1745436205@nixpkgs.nixlore.dev>
In-Reply-To: <339715.patch.4a534aabe376@nixpkgs.nixlore.dev>
References: <339715@nixpkgs.nixlore.dev> <339715.patch.4a534aabe376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339715#discussion_r1745436205
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "CLI utility to work with HDR10+ in HEVC files.";
> +    homepage = "https://github.com/quietvoid/hdr10plus_tool";

changelog and mainProgram
