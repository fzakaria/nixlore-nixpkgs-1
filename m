From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sun, 09 Jun 2024 17:41:22 +0000
Message-ID: <309156.rc1632358617@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.9a9388239df3@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.9a9388239df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632358617
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = alist;
> +      command = "${alist}/bin/alist version";
> +    };
> +  };
> +
> +  meta = with lib; {

No `meta.mainProgram` ?
