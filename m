From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: 18.20.4 -> 18.20.5
Date: Tue, 12 Nov 2024 22:53:58 +0000
Message-ID: <355530.rc1838909352@nixpkgs.nixlore.dev>
In-Reply-To: <355530.rc1838826615@nixpkgs.nixlore.dev>
References: <355530@nixpkgs.nixlore.dev> <355530.rc1838826615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355530#discussion_r1838909352
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -23,8 +23,8 @@ let
>  in
>  buildNodejs {
>    inherit enableNpm;
> -  version = "18.20.4";
> -  sha256 = "sha256-p2x+oblq62ljoViAYmDICUtiRNZKaWUp0CBUe5qVyio=";
> +  version = "18.20.5";
> +  sha256 = "76037b9bad0ab9396349282dbfcec1b872ff7bd8c8d698853bebd982940858bf";

Nah, we should use the hash signed by Node.js releaser, which is the one I'm using here
