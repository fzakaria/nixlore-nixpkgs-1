From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodeinfo: init at 0.3.2
Date: Sun, 12 May 2024 17:13:35 +0000
Message-ID: <307090.rc1597677979@nixpkgs.nixlore.dev>
In-Reply-To: <307090.patch.f0e4ac034a63@nixpkgs.nixlore.dev>
References: <307090@nixpkgs.nixlore.dev> <307090.patch.f0e4ac034a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307090#discussion_r1597677979
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    mainProgram = "nodeinfo";
> +    description = "A command line tool to query nodeinfo based on a given domain";
> +    homepage = "https://codeberg.org/thefederationinfo/nodeinfo-go";
> +    changelog = "https://codeberg.org/thefederationinfo/nodeinfo-go/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [_6543];

Format your code with `nixfmt-rfc-style`.
