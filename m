From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] gitlab-runner: 16.11.1 -> 17.1.0
Date: Sat, 06 Jul 2024 17:08:59 +0000
Message-ID: <321783.c2211821872@nixpkgs.nixlore.dev>
In-Reply-To: <321783@nixpkgs.nixlore.dev>
References: <321783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321783#issuecomment-2211821872
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not even a matter of release notes, I thought that major updates were banned from backporting !

[It is not](https://github.com/NixOS/nixpkgs/blob/c0acb02a188cb7e2406c50e6527b275a513d4d1b/CONTRIBUTING.md?plain=1#L504). As I noted in [#324554](https://github.com/NixOS/nixpkgs/pull/324554#issue-2390823656),

> Since GitLab only supports the last three releases as of their [release and maintenance policy](https://docs.gitlab.com/ee/policy/maintenance.html), #313984 needs to backported to stable, otherwise it would stop receiving security fixes soon.

Same applies to gitlab-runner.

> OTOH, it seems that GitLab hasn't been upgraded to a new major version - only GitlabRunner has.

#324554
