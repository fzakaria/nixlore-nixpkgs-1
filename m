From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geoserver: fix startup script and add nixos test
Date: Sat, 18 Nov 2023 10:18:11 +0000
Message-ID: <268187.rc1398183336@nixpkgs.nixlore.dev>
In-Reply-To: <268187.patch.a08880000dee@nixpkgs.nixlore.dev>
References: <268187@nixpkgs.nixlore.dev> <268187.patch.a08880000dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268187#discussion_r1398183336
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -320,6 +320,7 @@ in {
>    mimir = handleTest ./mimir.nix {};
>    garage = handleTest ./garage {};
>    gemstash = handleTest ./gemstash.nix {};
> +  geoserver = runTest ./geoserver.nix;

@sikmir, I am not sure if I should use handleTest or runTest here. Do you have some preference ?
