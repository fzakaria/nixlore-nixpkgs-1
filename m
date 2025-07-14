From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Mon, 14 Jul 2025 08:45:12 +0000
Message-ID: <421200.c3068457445@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#issuecomment-3068457445
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 thanks for precaution. I am confident that the addition of this package satisfies all the criterias listed in the abovementioned link.

- **General usability** : `jib-cli` is a mature and widely-used CLI tool for building container images, maintained by Google under the [Jib project](https://github.com/GoogleContainerTools/jib).
- **License**: Licensed under Apache 2.0 as [following](https://github.com/GoogleContainerTools/jib/blob/master/LICENSE).
- **Usage and ecosystem**: `jib` is broadly used in many CI/CD workflows and Java-based container build pipelines (it also has 14k stars on GitHub).
- **Upstream maintenance**: Upstream is actively maintained with recent commits and releases, with the GitHub issues and PRs being handled regularly.
- **Willing to maintain**: Yes, I'm listed as a maintainer and am committed to supporting this package for at least one complete Nixpkgs release life-cycle. If I become unavailable, I will ensure a suitable replacement is found.
