From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Sun, 22 Oct 2023 20:02:12 +0000
Message-ID: <262798.rc1367961988@nixpkgs.nixlore.dev>
In-Reply-To: <262798.rc1367961167@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev> <262798.rc1367961167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#discussion_r1367961988
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/rocprofiler/default.nix b/pkgs/development/rocm-modules/5/rocprofiler/default.nix
> @@ -79,16 +93,31 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      patchShebangs .

Actually scratch that, it's literally only ``build.sh`` that we could cut out.
Everything else should probably stay. In other words, not worth narrowing.
