From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: migrate to pytest-cov-stub
Date: Sun, 04 Aug 2024 20:49:25 +0000
Message-ID: <331138.c2267664356@nixpkgs.nixlore.dev>
In-Reply-To: <331138@nixpkgs.nixlore.dev>
References: <331138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331138#issuecomment-2267664356
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could maybe add a setup hook that appends `pytest-cov` to `relaxPythonDeps`, but `relaxPythonDepsHook` is only added to the build if `relaxPythonDeps` is populated at eval time
