From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] releaseTools, vmTools: remove old builders
Date: Thu, 17 Jul 2025 23:11:56 +0000
Message-ID: <423355.rc2214471195@nixpkgs.nixlore.dev>
In-Reply-To: <423355.patch.828aa55f163c@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev> <423355.patch.828aa55f163c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355#discussion_r2214471195
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -982,10 +732,6 @@ rec {
>        inherit expr;
>      };
>  
> -  # The set of supported RPM-based distributions.
> -
> -  rpmDistros = { };
> -

FWIW, I deliberately left this stuff around when removing all the existing EOL versions in case anyone wanted to re‐add support for newer ones. But it’ll survive in the commit log anyway, so meh.
