From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Thu, 14 Dec 2023 23:14:25 +0000
Message-ID: <273641.rc1427397006@nixpkgs.nixlore.dev>
In-Reply-To: <273641.r1782908168@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.r1782908168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1427397006
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      to learn and experiment with analog and digital electronic circuits and microcontrollers.
> +      It supports PIC, AVR, Arduino and other MCUs and MPUs.
> +    '';
> +    homepage = "https://simulide.com/";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "simulide";
> +    maintainers = with lib.maintainers; [ carloscraveiro tomasajt ];
> +    platforms = lib.platforms.unix;

I am working on a fix for the mac build, but I'll put that in another PR
Until then, could you change the platform to the only version that works?

```suggestion
    platforms = [ "x86_64-linux" ];
```
