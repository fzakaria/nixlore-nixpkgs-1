From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doom-bcc: 2018-01-04 -> zt-bcc 0.9.0
Date: Fri, 13 Dec 2024 19:15:28 +0000
Message-ID: <332951.rc1884377884@nixpkgs.nixlore.dev>
In-Reply-To: <332951.patch.10d795e7fd0b@nixpkgs.nixlore.dev>
References: <332951@nixpkgs.nixlore.dev> <332951.patch.10d795e7fd0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332951#discussion_r1884377884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/zdoom/zt-bcc.nix b/pkgs/games/doom-ports/zdoom/zt-bcc.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook preInstall
> +    install -D zt-bcc $out/bin/zt-bcc
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/zeta-group/zt-bcc";
> +    description = "Maintaned fork of Positron's original ACS/ACS95/BCS compiler.";

```suggestion
    description = "Maintained fork of Positron's original ACS/ACS95/BCS compiler";
```
