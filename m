From: "jsz4n" <jsz4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: add symlink to vcreate
Date: Wed, 25 Oct 2023 23:03:57 +0000
Message-ID: <263236.rc1372403530@nixpkgs.nixlore.dev>
In-Reply-To: <263236.rc1372396404@nixpkgs.nixlore.dev>
References: <263236@nixpkgs.nixlore.dev> <263236.rc1372396404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263236#discussion_r1372403530
X-GitHub-Login: jsz4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -97,6 +97,7 @@ stdenv.mkDerivation {
>      $out/lib/v -v $out/lib/cmd/tools/vdoc
>      $out/lib/v -v $out/lib/cmd/tools/vast
>      $out/lib/v -v $out/lib/cmd/tools/vvet
> +    $out/lib/v -v $out/lib/cmd/tools/vcreate

Ok, i am editing it. Thank you for the feedback.
