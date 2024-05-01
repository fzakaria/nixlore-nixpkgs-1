From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Wed, 01 May 2024 20:07:52 +0000
Message-ID: <306077.rc1586769881@nixpkgs.nixlore.dev>
In-Reply-To: <306077.rc1586769292@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev> <306077.rc1586769292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#discussion_r1586769881
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -9,7 +9,7 @@
>  , stdenv
>  , CoreServices
>  , Security
> -, zig

Ah thank you, I was just about to ask. Should I change this for all packages then?
