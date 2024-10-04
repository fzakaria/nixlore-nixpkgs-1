From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.319.1 -> 2.320.0
Date: Fri, 04 Oct 2024 10:11:46 +0000
Message-ID: <346347.c2393349810@nixpkgs.nixlore.dev>
In-Reply-To: <346347@nixpkgs.nixlore.dev>
References: <346347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346347#issuecomment-2393349810
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The release notes contain:
> 
> > Add jq, git, unzip and curl to default packages installed [actions/runner#3056](https://github.com/actions/runner/pull/3056)
> 
> Upstream added those packages to their Dockerfile. Shouldn't we also pass in those packages?

after reading comments in https://github.com/actions/runner/pull/3056, I am leaning towards no, but I will let maintainers decide
