From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Fri, 12 Jul 2024 11:08:00 +0000
Message-ID: <325545.rc1675693737@nixpkgs.nixlore.dev>
In-Reply-To: <325545.rc1675663652@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.rc1675663652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1675693737
X-GitHub-Login: lavafroth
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

This tool exposes two programs `seagoat-server` and `seagoat`. I'm not sure how to export both of them.
