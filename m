From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: init at 1.2.3
Date: Thu, 05 Sep 2024 03:07:16 +0000
Message-ID: <339616.rc1744742496@nixpkgs.nixlore.dev>
In-Reply-To: <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
References: <339616@nixpkgs.nixlore.dev> <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339616#discussion_r1744742496
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = "Simple, decentralized mesh VPN with WireGuard support.";
> +    longDescription = ''
> +      EasyTier is a simple, safe and decentralized VPN networking solution implemented
> +      with the Rust language and Tokio framework.
> +    '';
> +    license = licenses.asl20;
> +    platforms = with platforms; unix ++ windows;
> +    maintainers = with maintainers; [ ltrump ];

missing `mainProgram`
