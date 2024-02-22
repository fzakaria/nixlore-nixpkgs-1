From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nv-codec-headers: adopt and refactor
Date: Thu, 22 Feb 2024 19:39:34 +0000
Message-ID: <287918.rc1499830701@nixpkgs.nixlore.dev>
In-Reply-To: <287918.patch.719105a41315@nixpkgs.nixlore.dev>
References: <287918@nixpkgs.nixlore.dev> <287918.patch.719105a41315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287918#discussion_r1499830701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nv-codec-headers/make-nv-codec-headers.nix b/pkgs/development/libraries/nv-codec-headers/make-nv-codec-headers.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = {
> +    description = "FFmpeg version of headers for NVENC";
> +    homepage = "https://ffmpeg.org/";

```suggestion
    homepage = "https://ffmpeg.org/";
    downloagPage = "https://git.videolan.org/?p=ffmpeg/nv-codec-headers.git";
```
because when you paste the git url in a browser, you just get a 404
