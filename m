From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Fri, 10 Nov 2023 13:31:24 +0000
Message-ID: <266262.rc1389397005@nixpkgs.nixlore.dev>
In-Reply-To: <266262.rc1389391839@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev> <266262.rc1389391839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#discussion_r1389397005
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
> @@ -24,31 +22,24 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [
>      makeWrapper

> This can also be dropped.

Oops. Fixed now. Hopefully it's good to go. Many thanks!
