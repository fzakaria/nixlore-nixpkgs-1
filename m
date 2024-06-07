From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undertime: init at 4.0.0
Date: Fri, 07 Jun 2024 17:14:28 +0000
Message-ID: <315148.rc1631490722@nixpkgs.nixlore.dev>
In-Reply-To: <315148.rc1630086745@nixpkgs.nixlore.dev>
References: <315148@nixpkgs.nixlore.dev> <315148.rc1630086745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315148#discussion_r1631490722
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertime/package.nix b/pkgs/by-name/un/undertime/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    termcolor
> +    tabulate
> +    tzlocal
> +  ];
> +
> +  meta = {
> +    changelog = "https://gitlab.com/anarcat/undertime/-/raw/${version}/debian/changelog";
> +    description = "pick a meeting time across timezones from the commandline";

I copied it verbatim from the description for the package in debian. I don't care much either way, so I'll capitalize it, sure.
