From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.19.2 -> 4.19.3
Date: Thu, 14 Dec 2023 22:03:08 +0000
Message-ID: <270419.c1856747775@nixpkgs.nixlore.dev>
In-Reply-To: <270419@nixpkgs.nixlore.dev>
References: <270419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270419#issuecomment-1856747775
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A warning that is displayed when building the NixOS config if:
>
>     * `stateVersion`  is <= 23.11
>
>     * an additional option has not been enabled on the service to disable the warning
>
>     * `pkgs.samba.wafConfigureFlags` does not contain `--without-ad-dc`
>       ?
>
>
> It should cover most cases while not being too noisy for the majority of users.

Feel free to implement it (separately?), I do not use the nixpkgs samba service in my own setup. I do not intend to change anything related to the service in this PR, however, feel free to supersede it with one that does.
