From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-cmdb: init at 1.31, python3Packages.jsonxs: init at 0.6
Date: Thu, 06 Jun 2024 13:14:01 +0000
Message-ID: <317405.c2152436619@nixpkgs.nixlore.dev>
In-Reply-To: <317405@nixpkgs.nixlore.dev>
References: <317405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317405#issuecomment-2152436619
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I got some comments earlier that the pr titel and commits should include python3Packages., so I suggest updating your pr title to: python3Packages.jsonxs: init at 0.6; python3Packages.ansible-cmdb: init at 1.31 and you'r second commit to python3Packages.ansible-cmdb: init at 1.31
> 
> The `ansible-cmdb` package is not in the `python3Packages` package set (it’s an application, not python package), so it shouldn’t be prefixed. W.r.t. PR title, it’s the first time I’m hearing about this convention and I don’t think it’d scale to a more complex change sets, but I guess it’s fine since there are only two small init commits.

I see, my bad I oversaw this. I agree but I got these comments earlier on one of my pr's.
