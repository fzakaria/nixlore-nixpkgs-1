From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] beets: 2.0.0 -> 2.2.0
Date: Sun, 24 Nov 2024 07:01:39 +0000
Message-ID: <358086.rc1855380323@nixpkgs.nixlore.dev>
In-Reply-To: <358086.patch.138a57266b8d@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev> <358086.patch.138a57266b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086#discussion_r1855380323
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -39,15 +39,7 @@ let
> [...]
> -    # NOTE: This conditional can be removed when beets-stable is updated and
> -    # the default plugins test path is changed
> -    (if (lib.versions.majorMinor version) == "1.6" then
> -      "test/test_${name}.py"
> -    else
> -      "test/plugins/test_${name}.py"
> -    )
> -  ]

This change can be detached from the update commit.
