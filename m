From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add ailsa-sun
Date: Tue, 24 Sep 2024 09:14:48 +0000
Message-ID: <344165.rc1772969991@nixpkgs.nixlore.dev>
In-Reply-To: <344165.patch.fad6537e1223@nixpkgs.nixlore.dev>
References: <344165@nixpkgs.nixlore.dev> <344165.patch.fad6537e1223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344165#discussion_r1772969991
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -718,6 +718,11 @@
>      githubId = 79667753;
>      keys = [ { fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191"; } ];
>    };
> +  ailsa-sun = {
> +    name = "Ailsa Sun";
> +    email = "jjshenw@gmail.com";
> +    github = "ailsa-sun";

missing `githubId` (Your id is `135079815`, see https://api.github.com/users/ailsa-sun)
