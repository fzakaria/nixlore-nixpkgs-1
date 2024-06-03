From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 13:42:49 +0000
Message-ID: <316647.rc1624486590@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623412306@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623412306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624486590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      runHook postInstall
> +    '';
> +  };
> +in
> +stdenvNoCC.mkDerivation rec {
> +  inherit pname version;
> +
> +  buildInputs = [ protege-build ];

> P. S. It would be very interesting to investigate the sources of impurity in Java bytecode, so that we can aim at reproducible Java programs in the future. I don't know if anyone has ever made some research in that direction, but I find it likely.

That's something to mention at https://github.com/NixOS/nixpkgs/issues/313216 .

> Thank you!

You are welcome!

> On the bright side, `optimise`d stores can properly detect duplication even with differing directory structures, so all JAR dependencies are correctly hard-linked.

What is this `optimise` tool you are talking about?
