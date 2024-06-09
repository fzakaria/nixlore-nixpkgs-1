From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Sun, 09 Jun 2024 01:03:05 +0000
Message-ID: <317840.rc1632142389@nixpkgs.nixlore.dev>
In-Reply-To: <317840.rc1632136034@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev> <317840.rc1632136034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#discussion_r1632142389
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel-rust/package.nix b/pkgs/by-name/ws/wstunnel-rust/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "--skip=tcp::tests::test_proxy_connection"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Wstunnel uses the websocket protocol which is compatible with http in order to bypass firewalls and proxies.";
> +    mainProgram = "wstunnel";
> +    homepage    = "https://github.com/erebe/wstunnel";
> +    license     = with licenses; [ bsd3Clear ];

How to include the license here? It does sounds like a BSD variant thus a free license?
