From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 01:21:19 +0000
Message-ID: <398813.rc2048037231@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048037231
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
> +    homepage = "https://github.com/geph-official/geph5";
> +    changelog = "https://github.com/geph-official/geph5/releases/tag/geph5-client-v${finalAttrs.version}";
> +    mainProgram = "geph5-client";
> +    platforms = lib.platforms.linux;

It seems there should be `unix`.
https://github.com/geph-official/geph5/blob/d793aa89e862e11464c46f5cc0ab1b6011215f07/binaries/geph5-client/src/vpn.rs#L30
