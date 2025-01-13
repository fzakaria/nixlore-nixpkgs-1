From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Mon, 13 Jan 2025 17:39:50 +0000
Message-ID: <372403.rc1913566062@nixpkgs.nixlore.dev>
In-Reply-To: <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev> <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#discussion_r1913566062
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/Zagrios/bs-manager/blob/master/CHANGELOG.md";
> +    description = "BSManager: Your Beat Saber Assistant";
> +    homepage = "https://github.com/Zagrios/bs-manager";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "bs-manager";
> +    maintainers = with lib.maintainers; [ mistyttm ];

```suggestion
    maintainers = with lib.maintainers; [ mistyttm ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
