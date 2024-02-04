From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Sun, 04 Feb 2024 01:07:14 +0000
Message-ID: <281805.rc1477147560@nixpkgs.nixlore.dev>
In-Reply-To: <281805.patch.cd1d4f62bc53@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.patch.cd1d4f62bc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1477147560
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      --add-flags '-f ${scoreDirectory}/dopewars.sco'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Game simulating the life of a drug dealer in New York";
> +    homepage = "https://dopewars.sourceforge.io";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ geri1701 ];

Is there any `mainProgram`?
