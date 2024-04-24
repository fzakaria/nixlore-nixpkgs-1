From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Wed, 24 Apr 2024 12:00:57 +0000
Message-ID: <303912.rc1577764836@nixpkgs.nixlore.dev>
In-Reply-To: <303912.patch.cc20f5549c89@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.patch.cc20f5549c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1577764836
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atools/package.nix b/pkgs/by-name/at/atools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    qt5.qtwebengine
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/albar965/atools";
> +    description = "static library extending Qt for exception handling,
> +a log4j like logging framework, Flight Simulator related utilities like BGL reader
> +and more.";

Descriptions should not end with a dot.
```suggestion
    description = "A static library extending Qt for exception handling,
a log4j like logging framework, Flight Simulator related utilities like BGL reader
and more";
```
