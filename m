From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-tasks: init at 0-unstable-2024-04-30
Date: Thu, 18 Apr 2024 15:43:53 +0000
Message-ID: <305008.rc1570998871@nixpkgs.nixlore.dev>
In-Reply-To: <305008.patch.3e67371f1f92@nixpkgs.nixlore.dev>
References: <305008@nixpkgs.nixlore.dev> <305008.patch.3e67371f1f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305008#discussion_r1570998871
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-tasks/package.nix b/pkgs/by-name/co/cosmic-tasks/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  version = "unstable-2024-04-11";
> +
> +  src = fetchFromGitHub {
> +    owner = "edfloreshz";
> +    repo = "cosmic-tasks";
> +    rev = "3b3c8ef609cb27ddcc3510f0d5ca28afb286587f";
> +    hash = "sha256-qri9nRQIukFG/ZfiYO4lWHLBP6gFv0GgqLs2sbSwzR8=";
> +    #

What's with the empty comment?
