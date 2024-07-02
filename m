From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Tue, 02 Jul 2024 15:33:07 +0000
Message-ID: <323958.rc1662757850@nixpkgs.nixlore.dev>
In-Reply-To: <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1662757850
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/Future-Scholars/paperlib?tab=readme-ov-file";
> +    description = "An open-source academic paper management tool";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];
> +    mainProgram = "paperlib";

```suggestion
    mainProgram = "paperlib";
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
