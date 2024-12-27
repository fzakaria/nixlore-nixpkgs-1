From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: patch to fix build on llvm_19
Date: Fri, 27 Dec 2024 06:56:08 +0000
Message-ID: <367927.rc1898309197@nixpkgs.nixlore.dev>
In-Reply-To: <367927.rc1897095618@nixpkgs.nixlore.dev>
References: <367927@nixpkgs.nixlore.dev> <367927.rc1897095618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367927#discussion_r1898309197
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
> @@ -38,6 +38,7 @@ clangStdenv.mkDerivation (finalAttrs: {
>      ./match-wrappers.patch
>      # https://gitlab.com/ananicy-cpp/ananicy-cpp/-/merge_requests/27
>      ./reliable-mounts-file.patch
> +    ./fix-llvm-19-build.patch

Linked to the upstream MR instead
