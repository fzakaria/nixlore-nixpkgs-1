From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kimai: switch to buildComposerProject2 and tag
Date: Fri, 31 Jan 2025 21:02:19 +0000
Message-ID: <378353.rc1937978143@nixpkgs.nixlore.dev>
In-Reply-To: <378353.patch.6b78cb2bf53d@nixpkgs.nixlore.dev>
References: <378353@nixpkgs.nixlore.dev> <378353.patch.6b78cb2bf53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378353#discussion_r1937978143
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -26,7 +26,6 @@ php.buildComposerProject (finalAttrs: {
>          mbstring
>          pdo
>          tokenizer
> -        xml

I removed it as I saw `Warning: Module "xml" is already loaded in Unknown on line 0`
