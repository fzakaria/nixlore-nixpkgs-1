From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Sun, 12 Nov 2023 19:34:50 +0000
Message-ID: <265519.rc1390468577@nixpkgs.nixlore.dev>
In-Reply-To: <265519.rc1390448797@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.rc1390448797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1390468577
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zxtune/default.nix b/pkgs/applications/audio/zxtune/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +  version = "r5054";
> +
> +  outputs = [ "out" ];
> +
> +  src = fetchFromBitbucket {
> +    owner = "zxtune";
> +    repo = "zxtune";
> +    rev = "${version}";

Done.
