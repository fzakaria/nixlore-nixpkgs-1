From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msbuild-structured-log-viewer: 2.2.476 -> 2.2.490
Date: Sat, 17 May 2025 21:00:32 +0000
Message-ID: <407685.rc2094208816@nixpkgs.nixlore.dev>
In-Reply-To: <407685.patch.b59367ebe03a@nixpkgs.nixlore.dev>
References: <407685@nixpkgs.nixlore.dev> <407685.patch.b59367ebe03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407685#discussion_r2094208816
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
> @@ -14,13 +14,13 @@
>  }:
>  buildDotnetModule (finalAttrs: rec {

Wut? This is really weird, `finalAttrs` is meant to avoid `rec`
