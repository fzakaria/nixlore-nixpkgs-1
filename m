From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app: 0.9.0 -> 0.9.3
Date: Thu, 03 Apr 2025 09:36:27 +0000
Message-ID: <395691.r2739096443@nixpkgs.nixlore.dev>
In-Reply-To: <395691@nixpkgs.nixlore.dev>
References: <395691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395691#pullrequestreview-2739096443
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the bump!

#### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (N/A)
- [x] patches that are remotely available are fetched rather than vendored (N/A)

#### Possible improvements
- You could squash the change and the `nixfmt-rfc-style`-related commit into a single commit.

#### Comments
Builds and runs, but for some reason on my machine the scaling is messed up and
the network-related features don't work. But that also happens for
`modrinth-app-0.9.0`, both wrapped and unwrapped. But your change seems fine.

`nixpkgs-review` output (with smaller headings):

2 packages built:
modrinth-app modrinth-app-unwrapped

##### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395691`

---
##### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
