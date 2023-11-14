From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: fix macos build
Date: Tue, 14 Nov 2023 10:08:50 +0000
Message-ID: <267280.rc1392329954@nixpkgs.nixlore.dev>
In-Reply-To: <267280.rc1392317207@nixpkgs.nixlore.dev>
References: <267280@nixpkgs.nixlore.dev> <267280.rc1392317207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267280#discussion_r1392329954
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "The MacOS Rust bits in mitmproxy";
> +    homepage = "https://github.com/mitmproxy/mitmproxy_rs/tree/main/mitmproxy-macos";
> +    changelog = "https://github.com/mitmproxy/mitmproxy_rs/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fab ];

Can do though don't have experience with nixpkgs maintainers process
