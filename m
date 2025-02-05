From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3drive: init at 1.11.2
Date: Wed, 05 Feb 2025 02:28:58 +0000
Message-ID: <376825.rc1942163078@nixpkgs.nixlore.dev>
In-Reply-To: <376825.patch.1caf30c28856@nixpkgs.nixlore.dev>
References: <376825@nixpkgs.nixlore.dev> <376825.patch.1caf30c28856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376825#discussion_r1942163078
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3drive/package.nix b/pkgs/by-name/s3/s3drive/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  meta = with lib; {
> +    description = "Personal storage compatible with S3, WebDav and 70+ other Rclone back-ends";
> +    homepage = "https://s3drive.app/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ abueide ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    mainProgram = finalAttrs.pname;

someone else will have to answer this definitively, but I doubt this is recommended
