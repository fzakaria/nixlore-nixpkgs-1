From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 04:24:42 +0000
Message-ID: <370103.rc1900530739@nixpkgs.nixlore.dev>
In-Reply-To: <370103.patch.a5d01f718eaf@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.patch.a5d01f718eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1900530739
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
> @@ -58,15 +58,6 @@ python3Packages.buildPythonApplication rec {
>      # Import issue
>      "test_header_allocator"
>      "test_hybrid_stack_of_allocations_inside_ceval"
> -
> -    # snapshot-based tests are too fragile
> -    # see https://github.com/bloomberg/memray/issues/654

Ticket is now closed and fixed.
