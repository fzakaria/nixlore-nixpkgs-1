From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 16:19:06 +0000
Message-ID: <395656.rc2027351276@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2027323250@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2027323250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2027351276
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -20412,6 +20412,12 @@
>      githubId = 807447;
>      name = "Robert Scott";
>    };
> +  Rishabh5321 = {
> +    name = "Rishabh";
> +    email = "rishabh98818@gmail.com";
> +    github = "Rishabh5321";
> +    githubID = 40533251;

I'm not sure about this. Many of nixpkgs contributors's first PR consisted of a package addition.
And of course, you need to set a maintainer for this new package. It doesn't seem feasible for me to encourage a new contributor willing to add a package to spend some time "fixing stuff around" before he can be a maintainer.

I see what you mean, but I think it could not really work out in practice.
