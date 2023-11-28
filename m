From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 01:02:00 +0000
Message-ID: <269356.rc1406952984@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.02a2822def0f@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.02a2822def0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406952984
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -37,9 +37,13 @@
>        "openssl-1.1.1w"
>      ];
>    }; }
> +
> +  # used by pkgs/top-level/release-attrnames-superset.nix
> +, attrNamesOnly ? false

This needs an explanation! Generally this file should have a comment at the top explaining what it returns.
