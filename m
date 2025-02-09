From: "fccapria" <fccapria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassette-framework: init at 0.2.0
Date: Sun, 09 Feb 2025 09:10:33 +0000
Message-ID: <380406.rc1948043311@nixpkgs.nixlore.dev>
In-Reply-To: <380406.rc1947976260@nixpkgs.nixlore.dev>
References: <380406@nixpkgs.nixlore.dev> <380406.rc1947976260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380406#discussion_r1948043311
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cassette-framework/package.nix b/pkgs/by-name/ca/cassette-framework/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  pkg-config,

You're right, my mistake, I didn't look carefully before committing.
I'll rebase soon to have only one commit.
