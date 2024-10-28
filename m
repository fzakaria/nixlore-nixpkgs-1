From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parpd: init 2.3.0
Date: Mon, 28 Oct 2024 11:04:50 +0000
Message-ID: <346418.rc1818855644@nixpkgs.nixlore.dev>
In-Reply-To: <346418.rc1818845283@nixpkgs.nixlore.dev>
References: <346418@nixpkgs.nixlore.dev> <346418.rc1818845283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346418#discussion_r1818855644
X-GitHub-Login: stv0g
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

Yes, I did. But what do I miss? Its great to have a bot making such contributions. But in the end, I dont he would be capability of maintaining the package in the long run or triaging more complicated issues?

I guess we should have a human overseeing the package?

I can volunteer to maintain this package too.
