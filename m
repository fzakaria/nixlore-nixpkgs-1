From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Mon, 04 Dec 2023 13:06:08 +0000
Message-ID: <271496.rc1413847237@nixpkgs.nixlore.dev>
In-Reply-To: <271496.r1762360077@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.r1762360077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1413847237
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/surrealist/default.nix b/pkgs/development/tools/surrealist/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Powerful graphical SurrealDB query playground and database explorer for Browser and Desktop";
> +    homepage = "https://surrealist.starlane.studio";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];

set `mainProgram`
