From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 15:18:37 +0000
Message-ID: <288443.rc1491178971@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490279236@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490279236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1491178971
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/broadcast-box/package.nix b/pkgs/by-name/br/broadcast-box/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "WebRTC broadcast server";
> +    homepage = "https://github.com/Glimesh/broadcast-box";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jmanch ];
> +    platforms = [ "x86_64-linux" ];

No reason, just the only platform I've tested it on and due to a lack of familiarity with the `platforms` option. I'll try switching to `platforms.unix`, I assume automatic testing will catch any build problems?
