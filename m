From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rose-pine: init at 0-unstable-2024-03-01
Date: Fri, 01 Mar 2024 05:02:06 +0000
Message-ID: <292491.rc1508487260@nixpkgs.nixlore.dev>
In-Reply-To: <292491.patch.cce7bb25e112@nixpkgs.nixlore.dev>
References: <292491@nixpkgs.nixlore.dev> <292491.patch.cce7bb25e112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292491#discussion_r1508487260
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16582,6 +16582,11 @@
>        fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236";
>      }];
>    };
> +  rosehobgoblin = {
> +    name = "J. L. Bowden";
> +    github = "rosehobgoblin";
> +    githubId = "84164410";

this needs to be an integer 
https://gist.github.com/GrahamcOfBorg/14356eb528c57a9d7fa7588d2b51e087
