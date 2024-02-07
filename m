From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Wed, 07 Feb 2024 11:36:59 +0000
Message-ID: <286873.rc1481339668@nixpkgs.nixlore.dev>
In-Reply-To: <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev> <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#discussion_r1481339668
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk-chat/package.nix b/pkgs/by-name/sq/squawk-chat/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "squawk";
> +    homepage = "https://git.macaw.me/blue/squawk";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.annoyingrains ];
> +    mainProgram = "squawk";

What platforms are supported?
