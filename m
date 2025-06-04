From: "jcfj" <jcfj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Wed, 04 Jun 2025 04:27:42 +0000
Message-ID: <360031.c2938441704@nixpkgs.nixlore.dev>
In-Reply-To: <360031@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#issuecomment-2938441704
X-GitHub-Login: jcfj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jetbrains.idea-community` used to include a script called `…/idea-community/bin/idea.sh`, but it got renamed(?) to `…/idea-community/bin/idea` with this PR. This broke some other scripts, e.g. `…/idea-community/bin/format.sh`. It's not super tragic though, those other scripts are just thin wrappers. (Just mentioning it, I don't think it's worth opening an issue.)
