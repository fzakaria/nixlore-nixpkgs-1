From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Thu, 14 Dec 2023 21:07:03 +0000
Message-ID: <273773.rc1427285074@nixpkgs.nixlore.dev>
In-Reply-To: <273773.rc1427145281@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.rc1427145281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1427285074
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -95,6 +117,7 @@ in pkgs.stdenv.mkDerivation {
>    name = "nixpkgs-manual";
>  
>    nativeBuildInputs = with pkgs; [
> +    checkManpageUrls

Done!

I changed your suggestion to `-A manual -A manual.tests` so the workflow doesn't need to be modified to add other tests in the future.
