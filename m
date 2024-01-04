From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-design-demo: init at unstable-2024-01-08
Date: Thu, 04 Jan 2024 21:30:35 +0000
Message-ID: <266376.rc1442271119@nixpkgs.nixlore.dev>
In-Reply-To: <266376.patch.a2b769e6f6c6@nixpkgs.nixlore.dev>
References: <266376@nixpkgs.nixlore.dev> <266376.patch.a2b769e6f6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266376#discussion_r1442271119
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-design-demo/package.nix b/pkgs/by-name/co/cosmic-design-demo/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    wrapProgram "$out/bin/cosmic-design-demo" \
> +      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pop-os/cosmic-design-demo";
> +    description = "Design Demo for the COSMIC Desktop Environment";
> +    license = licenses.gpl3Only;

cosmic-design-demo is MPL 2.0
