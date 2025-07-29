From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.plover-lapwing-aio: init at 1.3.4
Date: Tue, 29 Jul 2025 23:54:29 +0000
Message-ID: <347354.rc2241246302@nixpkgs.nixlore.dev>
In-Reply-To: <347354.rc2241159620@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev> <347354.rc2241159620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354#discussion_r2241246302
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-dict-commands/default.nix b/pkgs/development/python-modules/plover-dict-commands/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  fetchPypi,
> +  python3Packages,

I appreciate the review but this stack of PRs has been abandoned for so long that it no longer merges and the versions it uses are all hopelessly out of date.  It's probably best if work continues on this project in https://github.com/NixOS/nixpkgs/pull/419593.  @Pandapip1, please feel free to take any code from here you find useful — I'll close this stack.
