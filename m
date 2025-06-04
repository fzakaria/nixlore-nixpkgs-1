From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Wed, 04 Jun 2025 15:55:08 +0000
Message-ID: <303209.rc2126943991@nixpkgs.nixlore.dev>
In-Reply-To: <303209.rc1825933542@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.rc1825933542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2126943991
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  passthru.tests = {
> +    upstream-integration = callPackage ./tests.nix { };
> +  };
> +
> +  meta = {
> +    # Broken on Darwin
> +    # aarch64 https://logs.ofborg.org/?key=nixos/nixpkgs.303209&attempt_id=383c1b9e-cdff-4d34-9375-4a242d566353
> +    # x86_64 https://logs.ofborg.org/?key=nixos/nixpkgs.303209&attempt_id=ab659636-0d8a-43dc-82c3-2414de44b6bc

It should support Darwin, if it fails I'll add a comment with the error message when it's gone through OfBorg.
