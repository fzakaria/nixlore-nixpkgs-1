From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Tue, 02 Jan 2024 11:41:57 +0000
Message-ID: <277597.rc1439373069@nixpkgs.nixlore.dev>
In-Reply-To: <277597.rc1439360257@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.rc1439360257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1439373069
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,37 @@
> +{ fetchFromGitHub, lib, mgitstatus, stdenv, testers }:

Still feels weird to do this for line lengths <80 haha.
