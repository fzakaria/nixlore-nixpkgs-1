From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] braa: init at 0.82
Date: Thu, 02 Nov 2023 21:34:37 +0000
Message-ID: <265083.rc1380804873@nixpkgs.nixlore.dev>
In-Reply-To: <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
References: <265083@nixpkgs.nixlore.dev> <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265083#discussion_r1380804873
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/braa/package.nix b/pkgs/by-name/br/braa/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [zlib];
> +
> +  installPhase = ''
> +    install -Dm755 braa $out/bin/braa
> +  '';
> +
> +  meta = with lib; {
> +    description = "A mass snmp scanner.";

 ```suggestion
     description = "A mass snmp scanner";
```
