From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Libsystem: remove broken `postFetch` step in `darling.src`
Date: Sun, 31 Mar 2024 18:08:28 +0000
Message-ID: <299969.rc1545758296@nixpkgs.nixlore.dev>
In-Reply-To: <299969.patch.4f911a72471a@nixpkgs.nixlore.dev>
References: <299969@nixpkgs.nixlore.dev> <299969.patch.4f911a72471a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299969#discussion_r1545758296
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -12,22 +12,11 @@ let
>      url = "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz";
>      sha256 = "11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf";

Please also update the hash.
