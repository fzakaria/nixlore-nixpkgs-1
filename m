From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamrip: 2.0.5 -> 2.0.5-unstable-2025-01-05
Date: Sun, 09 Mar 2025 18:31:54 +0000
Message-ID: <388446.rc1986388921@nixpkgs.nixlore.dev>
In-Reply-To: <388446.patch.923c36a9dff0@nixpkgs.nixlore.dev>
References: <388446@nixpkgs.nixlore.dev> <388446.patch.923c36a9dff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388446#discussion_r1986388921
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamrip/package.nix b/pkgs/by-name/st/streamrip/package.nix
> @@ -2,10 +2,8 @@
>    lib,
>    python3Packages,
>    fetchFromGitHub,
> -
>    ffmpeg,
>  }:
> -

Don't remove these blank lines. The first one separates the runtime dependencies from the ordered-by-appearance list of initial inputs (with `lib` being first by convention). The second one separates all inputs from the call to the function that creates the derivation.
