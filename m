From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: 6.3.0 -> 6.3.1
Date: Sun, 24 Mar 2024 03:37:35 +0000
Message-ID: <297542.rc1536730640@nixpkgs.nixlore.dev>
In-Reply-To: <297542.patch.a7e26c594971@nixpkgs.nixlore.dev>
References: <297542@nixpkgs.nixlore.dev> <297542.patch.a7e26c594971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297542#discussion_r1536730640
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/anydesk/default.nix b/pkgs/applications/networking/remote/anydesk/default.nix
> @@ -7,14 +7,14 @@ let
> [...]
>    pname = "anydesk";
> -  version = "6.3.0";
> +  version = "6.3.1";
>  
>    src = fetchurl {
>      urls = [
>        "https://download.anydesk.com/linux/anydesk-${version}-amd64.tar.gz"
>        "https://download.anydesk.com/linux/generic-linux/anydesk-${version}-amd64.tar.gz"

The second link seems to be 404?
