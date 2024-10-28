From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parpd: init 2.3.0
Date: Mon, 28 Oct 2024 11:06:59 +0000
Message-ID: <346418.rc1818858346@nixpkgs.nixlore.dev>
In-Reply-To: <346418.rc1818845283@nixpkgs.nixlore.dev>
References: <346418@nixpkgs.nixlore.dev> <346418.rc1818845283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346418#discussion_r1818858346
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parpd/package.nix b/pkgs/by-name/pa/parpd/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://roy.marples.name/projects/parpd";
> +    changelog = "https://github.com/NetworkConfiguration/parpd/releases/tag/v${finalAttrs.version}";
> +    description = "Proxy ARP Daemon that complies with RFC 1027";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];

Well it says "Bot is not a bot." so he isn't a bot
