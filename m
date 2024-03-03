From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioq3-scion init at unstable-2024-03-03
Date: Sun, 03 Mar 2024 23:23:06 +0000
Message-ID: <292027.rc1510425385@nixpkgs.nixlore.dev>
In-Reply-To: <292027.patch.d23188496956@nixpkgs.nixlore.dev>
References: <292027@nixpkgs.nixlore.dev> <292027.patch.d23188496956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292027#discussion_r1510425385
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pan-bindings/package.nix b/pkgs/by-name/pa/pan-bindings/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    vendorHash = "sha256-7EitdEJTRtiM29qmVnZUM6w68vCBI8mxZhCA7SnAxLA=";
> +  });
> +in
> +
> +stdenv.mkDerivation {
> +  name = "pan-bindings";
> +
> +  preBuild = "ls -lah ${goDeps}";

debugging cruft?
