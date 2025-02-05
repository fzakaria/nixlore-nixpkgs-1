From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwe: init at 0.0.17
Date: Wed, 05 Feb 2025 12:51:34 +0000
Message-ID: <379477.rc1942889380@nixpkgs.nixlore.dev>
In-Reply-To: <379477.patch.dde19949debe@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev> <379477.patch.dde19949debe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477#discussion_r1942889380
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  cargoHash = "sha256-uVNXlZ8bI4GiG73Xdkvq3Ay2iFpdgUtBLtBXpgYFOHg=";
> +
> +  meta = with lib; {
> +    description = "Personal knowledge management system (editor plugin & command line utility)";
> +    homepage = "https://iwe.md/";
> +    license = licenses.apache;
> +    mainProgram = "iwe";
> +  };

```suggestion
  meta = {
    description = "Personal knowledge management system (editor plugin & command line utility)";
    homepage = "https://iwe.md/";
    license = lib.licenses.asl20;
    mainProgram = "iwe";
  };
```
