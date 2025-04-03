From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Thu, 03 Apr 2025 17:57:33 +0000
Message-ID: <338794.rc2027497589@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r2027497589
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,619 @@
> [...]
> +      for i in /tmp/xxxxx/*/deps/v8/*; do
> +        cp -r $i Common/3dParty/v8_89/v8/
> +      done
> +
> +      cd $BUILDRT/DesktopEditor/doctrenderer
> +    '';
> +  };
> +  htmlrenderer = buildCoreComponent "HtmlRenderer" {

Seems unused?
