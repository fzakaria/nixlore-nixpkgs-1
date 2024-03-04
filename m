From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: 3.0.0 -> 3.0.1
Date: Mon, 04 Mar 2024 14:50:40 +0000
Message-ID: <293095.rc1511286515@nixpkgs.nixlore.dev>
In-Reply-To: <293095.patch.d32ea9560f5c@nixpkgs.nixlore.dev>
References: <293095@nixpkgs.nixlore.dev> <293095.patch.d32ea9560f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293095#discussion_r1511286515
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
> @@ -8,13 +8,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "rapidfuzz-cpp";
> -  version = "3.0.0";
> +  version = "3.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "maxbachmann";

owner changed to rapidfuzz, same for homepage.
