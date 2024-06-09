From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Sun, 09 Jun 2024 00:07:41 +0000
Message-ID: <317840.rc1632135702@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#discussion_r1632135702
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel-rust/package.nix b/pkgs/by-name/ws/wstunnel-rust/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  checkFlags = [
> +    # make use of network connection
> +    "--skip=tcp::tests::test_proxy_connection"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Wstunnel uses the websocket protocol which is compatible with http in order to bypass firewalls and proxies.";

Description should not contain package name, should be short and concise, and shouldn't end with a period.
