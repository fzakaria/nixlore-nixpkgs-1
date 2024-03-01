From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-navigator: init at 24.2.0; ansible-builder: init at 3.0.1; bindep: init at 2.11.0; onigurumacffi: init at 1.3.0
Date: Fri, 01 Mar 2024 11:19:25 +0000
Message-ID: <290631.rc1508851399@nixpkgs.nixlore.dev>
In-Reply-To: <290631.patch.d52b7353cca1@nixpkgs.nixlore.dev>
References: <290631@nixpkgs.nixlore.dev> <290631.patch.d52b7353cca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290631#discussion_r1508851399
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onigurumacffi/default.nix b/pkgs/development/python-modules/onigurumacffi/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    cffi
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python cffi bindings for the oniguruma regex engine";
> +    homepage = "https://github.com/asottile/onigurumacffi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

:/
