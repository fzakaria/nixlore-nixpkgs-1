From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Sun, 17 Nov 2024 16:01:43 +0000
Message-ID: <320806.rc1845504526@nixpkgs.nixlore.dev>
In-Reply-To: <320806@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#discussion_r1845504526
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1941,6 +1941,14 @@
>      githubId = 706854;
>      name = "Etienne Laurin";
>    };
> +  atomicptr = {

This should be a separate commit.
