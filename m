From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paratest: init at 7.4.1
Date: Sat, 10 Feb 2024 15:21:36 +0000
Message-ID: <287791.rc1485167021@nixpkgs.nixlore.dev>
In-Reply-To: <287791.rc1485162359@nixpkgs.nixlore.dev>
References: <287791@nixpkgs.nixlore.dev> <287791.rc1485162359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287791#discussion_r1485167021
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paratest/package.nix b/pkgs/by-name/pa/paratest/package.nix
> @@ -0,0 +1,28 @@
> +{ php, fetchFromGitHub, lib }:
> +
> +let
> +  phpPackage = php.withExtensions ({ enabled, all }: enabled ++ [ all.pcov ]);
> +in php.buildComposerProject (finalAttrs: {

Not sure if I prefer this solution as I think the other one is easier to read. But I don't care enough so I just applied it.
