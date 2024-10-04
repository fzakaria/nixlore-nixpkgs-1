From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.319.1 -> 2.320.0
Date: Fri, 04 Oct 2024 10:04:00 +0000
Message-ID: <346347.c2393336010@nixpkgs.nixlore.dev>
In-Reply-To: <346347@nixpkgs.nixlore.dev>
References: <346347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346347#issuecomment-2393336010
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release notes contain:
> Add jq, git, unzip and curl to default packages installed https://github.com/actions/runner/pull/3056

Upstream added those packages to their Dockerfile. Shouldn't we also pass in those packages?
