From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnote: init at 0.15.1
Date: Sun, 29 Dec 2024 11:05:20 +0000
Message-ID: <366799.rc1899109698@nixpkgs.nixlore.dev>
In-Reply-To: <366799.patch.73982e94c6ae@nixpkgs.nixlore.dev>
References: <366799@nixpkgs.nixlore.dev> <366799.patch.73982e94c6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366799#discussion_r1899109698
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    changelog = "https://github.com/dnote/dnote/blob/cli-v${version}/CHANGELOG.md";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = with lib.licenses; [
> +      gpl3Only
> +      agpl3Only
> +    ];
> +  };

```suggestion
    description = "Simple command line notebook for programmers";
    homepage = "https://www.getdnote.com/";
    changelog = "https://github.com/dnote/dnote/blob/cli-v${version}/CHANGELOG.md";
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ bot-wxt1221 ];
    license = with lib.licenses; [
      gpl3Only
      agpl3Only
    ];
    mainProgram = "dnote";
  };
```
Is `dnote` the name of the binary ?
