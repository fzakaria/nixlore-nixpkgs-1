From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Sun, 21 Jan 2024 05:22:36 +0000
Message-ID: <282470.rc1460720342@nixpkgs.nixlore.dev>
In-Reply-To: <282470.r1834980551@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.r1834980551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1460720342
X-GitHub-Login: dotlambda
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

```suggestion
    license = licenses.gpl3Only;
```
as far as I can tell
