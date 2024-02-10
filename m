From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Sat, 10 Feb 2024 03:53:45 +0000
Message-ID: <286284.rc1484944548@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1484366044@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1484366044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1484944548
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17374,6 +17374,12 @@
>      github = "shymega";
>      githubId = 1334592;
>    };
> +  siddarthkay = {

Anderson means you should have two commits: one adding yourself to the maintainers list and another for adding the package. The commit message should be something like `maintainers: add siddarthkay`
