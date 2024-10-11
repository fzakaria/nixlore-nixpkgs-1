From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.3 -> 0.3.4
Date: Fri, 11 Oct 2024 07:50:25 +0000
Message-ID: <347599.rc1796566826@nixpkgs.nixlore.dev>
In-Reply-To: <347599.rc1795618695@nixpkgs.nixlore.dev>
References: <347599@nixpkgs.nixlore.dev> <347599.rc1795618695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347599#discussion_r1796566826
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "https://releases.lmstudio.ai/darwin/arm64/${version}/LM-Studio-${version}-arm64.dmg";

Perhaps--but the thing is, they keep changing around the URLs on us (at least for the Linux folks--Mac seems stabler). I'm kinda wondering if we should go the other way and just hardcode the URL every time until they get their act together.
