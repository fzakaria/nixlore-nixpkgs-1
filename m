From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.faster-whisper: 1.1.0 -> 1.1.1
Date: Thu, 09 Jan 2025 18:19:30 +0000
Message-ID: <372406.rc1909260255@nixpkgs.nixlore.dev>
In-Reply-To: <372406.patch.7a15743b54c6@nixpkgs.nixlore.dev>
References: <372406@nixpkgs.nixlore.dev> <372406.patch.7a15743b54c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372406#discussion_r1909260255
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15974,6 +15972,8 @@ self: super: with self; {
>  
>    tellduslive = callPackage ../development/python-modules/tellduslive { };
>  
> +  telnetlib = if pythonAtLeast "3.13" then callPackage ../development/python-modules/telnetlib { } else null;

... whereas https://pypi.org/project/telnetlib/ doesn't.
