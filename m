From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezytdl: init at 3.0.0-dev.443
Date: Tue, 06 Aug 2024 10:37:23 +0000
Message-ID: <332675.rc1705310280@nixpkgs.nixlore.dev>
In-Reply-To: <332675.patch.f1675d042767@nixpkgs.nixlore.dev>
References: <332675@nixpkgs.nixlore.dev> <332675.patch.f1675d042767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332675#discussion_r1705310280
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/ezytdl/package.nix b/pkgs/by-name/ez/ezytdl/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    mainProgram = "ezytdl";
> +    platforms = [
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };

```suggestion
  meta = {
    description = "Advanced electron-based frontend for yt-dlp";
    homepage = "https://github.com/sylviiu/ezytdl";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ByteSudoer ];
    mainProgram = "ezytdl";
    platforms = [
      "x86_64-darwin"
      "x86_64-linux"
    ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
```
