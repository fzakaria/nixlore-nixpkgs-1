From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dclock: init at 0.1.0
Date: Tue, 03 Dec 2024 23:09:28 +0000
Message-ID: <361576.c2515758107@nixpkgs.nixlore.dev>
In-Reply-To: <361576@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576#issuecomment-2515758107
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things to change about your commits, when adding a new maintainer your commit message should follow this format `maintainers: add travgm` and your commit for adding the package should be of the format `package_name: init at version_number`

You only need the two commits for the maintainers list and the package, the rest of the commits can be squashed through `git rebase`

You can reference my [first commit](https://github.com/NixOS/nixpkgs/pull/347300#event-14616729669) here and see how I was guided
