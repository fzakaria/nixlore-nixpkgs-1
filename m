From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pastebinit: change upstream to maintained fork, add tests, and manpage
Date: Tue, 21 Nov 2023 07:51:51 +0000
Message-ID: <268803.rc1400149906@nixpkgs.nixlore.dev>
In-Reply-To: <268803@nixpkgs.nixlore.dev>
References: <268803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268803#discussion_r1400149906
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/default.nix b/pkgs/tools/misc/pastebinit/default.nix
> @@ -3,47 +3,74 @@
> [...]
>    '';
>  
>    meta = with lib; {
> -    homepage = "https://launchpad.net/pastebinit";
> +    homepage = "https://launchpad.net/ubuntu/+source/pastebinit";
>      description = "A software that lets you send anything you want directly to a pastebin from the command line";
> -    maintainers = with maintainers; [ raboof ];
> +    maintainers = with maintainers; [ raboof samuel-martineau ];

Thanks for adding yourself as maintainer!
