From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sync_music: init at 0.5.0
Date: Thu, 28 Dec 2023 20:33:57 +0000
Message-ID: <276515.rc1437870681@nixpkgs.nixlore.dev>
In-Reply-To: <276515.r1798396181@nixpkgs.nixlore.dev>
References: <276515@nixpkgs.nixlore.dev> <276515.r1798396181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276515#discussion_r1437870681
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sync_music/package.nix b/pkgs/by-name/sy/sync_music/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  # checkPhase = ''
> +  #   runHook preCheck
> +  #   runHook postCheck
> +  # '';
> +
> +  meta = with lib; {
> +    description = " Sync music library to external devices ";

```suggestion
    description = " Sync music library to external devices";
    homepage = "https://github.com/fetzerch/sync_music";
    changelog = "https://github.com/fetzerch/sync_music/releases/tag/${src.rev}";
    mainProgram = "sync_music";
```
