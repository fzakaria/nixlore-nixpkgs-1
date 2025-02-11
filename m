From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 11.1.2 -> 11.1.3, build from source
Date: Tue, 11 Feb 2025 21:15:14 +0000
Message-ID: <334933.c2652084177@nixpkgs.nixlore.dev>
In-Reply-To: <334933@nixpkgs.nixlore.dev>
References: <334933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334933#issuecomment-2652084177
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For aarch64-linux, I think `distutils` might be required by one of the node modules (see [review logs](https://github.com/eljamm/nixpkgs-reviewing-workspace/actions/runs/13272366127/job/37054585817#step:7:735))
