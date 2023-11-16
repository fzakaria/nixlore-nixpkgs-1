From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker socket location in /run/user?
Date: Thu, 16 Nov 2023 17:17:59 +0000
Message-ID: <265419.c1814892039@nixpkgs.nixlore.dev>
In-Reply-To: <265419@nixpkgs.nixlore.dev>
References: <265419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265419#issuecomment-1814892039
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with adding a conditional that checks if user is root, sets DOCKER_HOST with /var/run/docker.sock

Or just don't set it.

> Because, with rootless config, the docker.sock for root still available and still can be used

I also think so.
