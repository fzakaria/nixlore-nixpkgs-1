From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-navigator: init at 24.2.0; ansible-builder: init at 3.0.1; bindep: init at 2.11.0; onigurumacffi: init at 1.3.0
Date: Fri, 01 Mar 2024 11:18:17 +0000
Message-ID: <290631.rc1508850273@nixpkgs.nixlore.dev>
In-Reply-To: <290631.patch.e26617d268cc@nixpkgs.nixlore.dev>
References: <290631@nixpkgs.nixlore.dev> <290631.patch.e26617d268cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290631#discussion_r1508850273
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bindep/default.nix b/pkgs/development/python-modules/bindep/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    parsley
> +    pbr
> +    packaging
> +    distro
> +  ];
> +
> +  patchPhase = ''
> +    export PBR_VERSION=5.11.1

Explain this magic env var using a code comment.
