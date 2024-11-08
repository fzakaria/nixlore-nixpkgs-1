From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devmode: make reusable
Date: Fri, 08 Nov 2024 21:40:53 +0000
Message-ID: <354556.rc1835085627@nixpkgs.nixlore.dev>
In-Reply-To: <354556.rc1834997725@nixpkgs.nixlore.dev>
References: <354556@nixpkgs.nixlore.dev> <354556.rc1834997725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354556#discussion_r1835085627
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -1,32 +1,32 @@
> [...]
>      <html>
>      <head>
>        <style>
>          @media (prefers-color-scheme: dark) {
>            :root { filter: invert(100%); }
>          }
> -      </style>
> -    </head>

Yes, thanks for catching that.
