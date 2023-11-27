From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Mon, 27 Nov 2023 21:25:27 +0000
Message-ID: <270215.rc1406765674@nixpkgs.nixlore.dev>
In-Reply-To: <270215.rc1406086545@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev> <270215.rc1406086545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#discussion_r1406765674
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mtv-dl/default.nix b/pkgs/tools/misc/mtv-dl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command line tool to download videos from sources available through MediathekView";
> +    homepage = "https://github.com/fnep/mtv_dl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jtrees ];
> +  };

Ah, good point. I added it.
