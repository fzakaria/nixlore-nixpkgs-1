From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Fri, 31 Jan 2025 22:58:51 +0000
Message-ID: <309642.rc1938069256@nixpkgs.nixlore.dev>
In-Reply-To: <309642.patch.c0ed93298053@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev> <309642.patch.c0ed93298053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#discussion_r1938069256
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = {
> +    homepage = "https://framagit.org/tractor/tractor";
> +    description = "setup a proxy with Onion Routing via TOR and optionally obfs4proxy";

```suggestion
    description = "Setup a proxy with Onion Routing via TOR and optionally obfs4proxy";
```
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
