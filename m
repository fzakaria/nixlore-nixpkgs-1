From: "ryanccn" <ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Sat, 18 May 2024 02:33:38 +0000
Message-ID: <311799.rc1605657877@nixpkgs.nixlore.dev>
In-Reply-To: <311799.patch.59921e79a26b@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev> <311799.patch.59921e79a26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#discussion_r1605657877
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    execution = callPackage ./tests.nix { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Ratchet: A tool for securing CI/CD workflows with version pinning.";

```suggestion
    description = "A tool for securing CI/CD workflows with version pinning.";
```
