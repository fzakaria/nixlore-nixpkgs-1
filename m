From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Fri, 12 Jul 2024 10:37:26 +0000
Message-ID: <325545.rc1675663652@nixpkgs.nixlore.dev>
In-Reply-To: <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1675663652
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    wrapProgram $out/bin/seagoat-server \
> +      --prefix PATH : "${ripgrep}/bin"
> +  '';
> +
> +  meta = with lib; {
> +    description = "local-first semantic code search engine";
> +    homepage = "https://kantord.github.io/SeaGOAT/";
> +    license = licenses.mit;

missing `mainProgram`
