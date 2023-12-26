From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Tue, 26 Dec 2023 13:24:42 +0000
Message-ID: <276376.rc1436457550@nixpkgs.nixlore.dev>
In-Reply-To: <276376.rc1435798679@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.rc1435798679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1436457550
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2423,6 +2423,11 @@
>      githubId = 185443;
>      name = "Alexey Lebedeff";
>    };
> +  binarycat = {
> +      email = "binarycat@envs.net";
> +      github = "lolbinarycat";

Understandable. As I see it, it is optional together with the `github` field, so *if* you set `github` you also need to set `githubId`.
