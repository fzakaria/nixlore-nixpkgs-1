From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texpresso: init at 0-unstable-2024-03-24
Date: Tue, 26 Mar 2024 12:20:11 +0000
Message-ID: <299168.rc1539118963@nixpkgs.nixlore.dev>
In-Reply-To: <299168.patch.111f39d7f231@nixpkgs.nixlore.dev>
References: <299168@nixpkgs.nixlore.dev> <299168.patch.111f39d7f231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299168#discussion_r1539118963
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
> @@ -0,0 +1,19 @@
> +{ tectonic-unwrapped, fetchFromGitHub }:
> +tectonic-unwrapped.override (old: {

Can a simple overrideAttrs not be used here instead of overriding rustPlatform to inject the new src field?
