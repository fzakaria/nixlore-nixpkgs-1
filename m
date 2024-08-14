From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Wed, 14 Aug 2024 08:29:41 +0000
Message-ID: <301876.rc1716518219@nixpkgs.nixlore.dev>
In-Reply-To: <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev> <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#discussion_r1716518219
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    libpng
> +    zlib
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fhomolka/qpakman";
> +    description = "A command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";

```suggestion
    description = "command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
```
