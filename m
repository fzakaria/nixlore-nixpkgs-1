From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Sun, 22 Oct 2023 19:55:22 +0000
Message-ID: <262798.rc1367961167@nixpkgs.nixlore.dev>
In-Reply-To: <262798.patch.977784c08e7a@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev> <262798.patch.977784c08e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#discussion_r1367961167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/rocprofiler/default.nix b/pkgs/development/rocm-modules/5/rocprofiler/default.nix
> @@ -79,16 +93,31 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      patchShebangs .

not sure how feasible it is to narrow this down
