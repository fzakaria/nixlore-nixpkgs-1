From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahconsole: init at 0.1.3
Date: Mon, 12 Aug 2024 11:20:20 +0000
Message-ID: <333748.rc1713575707@nixpkgs.nixlore.dev>
In-Reply-To: <333748.rc1713408824@nixpkgs.nixlore.dev>
References: <333748@nixpkgs.nixlore.dev> <333748.rc1713408824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333748#discussion_r1713575707
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yeahconsole/default.nix b/pkgs/applications/misc/yeahconsole/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sed -i "s@PREFIX = /usr/local@PREFIX = $out@g" Makefile
> +  '';
> +
> +  meta = with lib; {
> +    description = "YeahConsole turns an xterm into a gamelike console";
> +    homepage = "https://github.com/jceb/yeahconsole";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ jceb ];

Thanks, added you suggestion.
