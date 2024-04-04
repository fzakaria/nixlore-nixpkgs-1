From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Thu, 04 Apr 2024 07:04:28 +0000
Message-ID: <300343.rc1551042499@nixpkgs.nixlore.dev>
In-Reply-To: <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1551042499
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19427,6 +19427,12 @@
>      githubId = 2389333;
>      name = "Andy Tockman";
>    };
> +  tcmal = {
> +    email = "me@aria.rip";
> +    github = "tcmal";
> +    githubId = "4183876";

You may want to make this an integer instead of a string.
