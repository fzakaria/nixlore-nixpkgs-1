From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2-to-ndi: init at 0-unstable-2022-09-14
Date: Tue, 29 Oct 2024 09:31:43 +0000
Message-ID: <279586.rc1820433008@nixpkgs.nixlore.dev>
In-Reply-To: <279586.rc1818117385@nixpkgs.nixlore.dev>
References: <279586@nixpkgs.nixlore.dev> <279586.rc1818117385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279586#discussion_r1820433008
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v4/v4l2-to-ndi/package.nix b/pkgs/by-name/v4/v4l2-to-ndi/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    cp -r build $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "A video input (V4L2) to NDI converter";
> +    homepage = "https://github.com/lplassman/V4L2-to-NDI";
> +    license = licenses.mit;
> +    maintainers = with pkgs; [ pinpox MayNiklas ];

Fixed
