From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proto: init at 0.32.2
Date: Thu, 04 Apr 2024 15:10:11 +0000
Message-ID: <301492.rc1551871378@nixpkgs.nixlore.dev>
In-Reply-To: <301492.rc1551385274@nixpkgs.nixlore.dev>
References: <301492@nixpkgs.nixlore.dev> <301492.rc1551385274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301492#discussion_r1551871378
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  postInstall = ''
> +    # proto looks up a proto-shim executable file in $PROTO_LOOKUP_DIR
> +    wrapProgram $out/bin/${pname} \
> +      --set PROTO_LOOKUP_DIR $out/bin
> +  '';
> +
> +  meta = with lib; {

Updated in https://github.com/NixOS/nixpkgs/pull/301492/commits/33faeb8faf5c8a3882c3151cbf1976c927a67ec4.
