From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] New package ankama-launcher
Date: Tue, 20 Aug 2024 13:35:39 +0000
Message-ID: <336028.rc1723328981@nixpkgs.nixlore.dev>
In-Reply-To: <336028@nixpkgs.nixlore.dev>
References: <336028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336028#discussion_r1723328981
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +      Also don't use a vpn or proxy or you won't be able to download the source or connect to Ankama's servers.
> +    '';
> +    homepage = "https://www.ankama.com/en/launcher";
> +    license = lib.licenses.unfree;
> +    mainProgram = "ankama-launcher";
> +    maintainers = with lib.maintainers; [ harbiinger ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];

```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
```
