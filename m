From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] qdrant: add patch for CVE-2024-3078
Date: Tue, 16 Apr 2024 21:42:38 +0000
Message-ID: <304371.rc1567972514@nixpkgs.nixlore.dev>
In-Reply-To: <304371.patch.905123fc6060@nixpkgs.nixlore.dev>
References: <304371@nixpkgs.nixlore.dev> <304371.patch.905123fc6060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304371#discussion_r1567972514
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/qdrant/default.nix b/pkgs/servers/search/qdrant/default.nix
> @@ -2,6 +2,7 @@
>  , rustPlatform
>  , fetchFromGitHub
>  , protobuf
> +, fetchpatch

```suggestion

```
