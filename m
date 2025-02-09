From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.11
Date: Sun, 09 Feb 2025 18:46:21 +0000
Message-ID: <356843.rc1948168143@nixpkgs.nixlore.dev>
In-Reply-To: <356843.rc1948080364@nixpkgs.nixlore.dev>
References: <356843@nixpkgs.nixlore.dev> <356843.rc1948080364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356843#discussion_r1948168143
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -33,7 +33,7 @@
>  
>  clangStdenv.mkDerivation (finalAttrs: {
>    pname = "aseprite";
> -  version = "1.3.7";
> +  version = "1.3.11";

Oh, wow; no idea how that happened (think maybe I forgot to add back the hash when force pushing?). Regardless I'll update it, thanks for pointing it out! :)
