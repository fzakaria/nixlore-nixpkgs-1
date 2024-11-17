From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imfile: init at 1.1.0
Date: Sun, 17 Nov 2024 17:37:36 +0000
Message-ID: <314821.rc1845546336@nixpkgs.nixlore.dev>
In-Reply-To: <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
References: <314821@nixpkgs.nixlore.dev> <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314821#discussion_r1845546336
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imfile/package.nix b/pkgs/by-name/im/imfile/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  meta = with lib; {
> +    description = "A full-featured download manager";
> +    homepage = "https://imfile.io";
> +    changelog = "https://github.com/imfile-io/imfile-desktop/releases/tag/v${version}";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
> +    mainProgram = "imfile";
> +    maintainers = with maintainers; [ Zh40Le1ZOOB ];

```suggestion
    maintainers = with maintainers; [ Zh40Le1ZOOB ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
