From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Tue, 26 Dec 2023 16:19:17 +0000
Message-ID: <276376.rc1436525608@nixpkgs.nixlore.dev>
In-Reply-To: <276376.rc1435798679@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.rc1435798679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1436525608
X-GitHub-Login: Janik-Haag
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

@piegamesde is correct, if you set github, you also have to set githubId so some of our automation, like inviting you in the github org works. I would recommend you to set the github stuff but it's not mandatory.
