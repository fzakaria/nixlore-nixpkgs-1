From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b2sdk: 2.5.1 -> 2.6.0
Date: Thu, 14 Nov 2024 03:50:57 +0000
Message-ID: <355141.rc1841523561@nixpkgs.nixlore.dev>
In-Reply-To: <355141.patch.98d7b852a55b@nixpkgs.nixlore.dev>
References: <355141@nixpkgs.nixlore.dev> <355141.patch.98d7b852a55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355141#discussion_r1841523561
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
> @@ -81,6 +80,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/Backblaze/b2-sdk-python";
>      changelog = "https://github.com/Backblaze/b2-sdk-python/blob/v${version}/CHANGELOG.md";
>      license = licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ pmw ];

Can you put this change in a separate commit, please.
