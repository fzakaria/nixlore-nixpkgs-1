From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: migrate to pytest-cov-stub
Date: Sun, 04 Aug 2024 20:47:45 +0000
Message-ID: <331138.c2267663944@nixpkgs.nixlore.dev>
In-Reply-To: <331138@nixpkgs.nixlore.dev>
References: <331138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331138#issuecomment-2267663944
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could set it to the current major version and leave the minor and patch version at zero. 
I don't want to rebuild all dependents of `pytest-cov-stub` each time the version of `pytest-cov` is bumped, it kinda defeats the purpose. Let's look at that when we get there
