From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: add extra passthru
Date: Sun, 15 Jun 2025 08:53:09 +0000
Message-ID: <412568.rc2147496705@nixpkgs.nixlore.dev>
In-Reply-To: <412568.patch.d19f6eaf6f46@nixpkgs.nixlore.dev>
References: <412568@nixpkgs.nixlore.dev> <412568.patch.d19f6eaf6f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412568#discussion_r2147496705
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -299,6 +300,7 @@ let
>  
>          passthru =
>            previousAttrs.passthru or { }
> +          // extraPassthru
>            // basicArgs

Not related to this PR but kind strange that we are merging `basicArgs` to `passthru`.
