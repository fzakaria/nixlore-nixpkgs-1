From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Sun, 21 Jan 2024 17:10:02 +0000
Message-ID: <282470.rc1460998738@nixpkgs.nixlore.dev>
In-Reply-To: <282470.rc1460720342@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.rc1460720342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1460998738
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/peergos/default.nix b/pkgs/applications/networking/p2p/peergos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/share/peergos/ && cd $out/share/peergos/
> +    ${jre}/bin/java -jar $out/share/java/peergos.jar
> +    '';
> +
> +  meta = with lib; {
> +    description = "A p2p, secure file storage, social network and application protocol";
> +    homepage = "https://peergos.org/";
> +    license = licenses.agpl3Only;

[peergos](https://github.com/Peergos/Peergos)... Sorry, now i see [web-ui](https://github.com/Peergos/web-ui) has GPL3, what license should i use in this case? They're both used in this package.
