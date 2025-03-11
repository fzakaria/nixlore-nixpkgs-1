From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 11 Mar 2025 23:47:43 +0000
Message-ID: <384691.rc1990310064@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1990310064
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -66,6 +66,7 @@ let
>          cmakeFlags = [
>            "-D g15=OFF"
>            "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
> +          "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds

But what does this option do?
