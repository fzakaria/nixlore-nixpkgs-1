From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 18 Aug 2024 12:15:26 +0000
Message-ID: <333545.rc1720963461@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1720963461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/adapted/nextcloud-app-recognize.nix b/pkgs/servers/nextcloud/packages/adapted/nextcloud-app-recognize.nix
> @@ -0,0 +1,51 @@
> [...]
> +      chmod -R a-w $out
> +    fi
> +  '';
> +
> +  meta = with lib; {
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ beardhatcode ];
> +    longDescription = ''

We always must add a description
