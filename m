From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 09:48:03 +0000
Message-ID: <296581.rc1527459271@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527458950@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527458950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527459271
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1647,6 +1647,7 @@
>      email = "me@artem.ist";
>      github = "artemist";
>      githubId = 1226638;
> +    matrix = "@artemist:mildlyfunctional.gay";

not quite... it was added by artemis, who has been collaborating with me on this project, on our private staging branch, but I suppose this diff does remove the attribution for that line, which is probably important for the maintainers file.
