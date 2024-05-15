From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gungnir: init at 1.0.8
Date: Wed, 15 May 2024 09:22:13 +0000
Message-ID: <311881.c2112009937@nixpkgs.nixlore.dev>
In-Reply-To: <311881@nixpkgs.nixlore.dev>
References: <311881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311881#issuecomment-2112009937
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you should leave the `v` in front of the version in the commit message out. that how people do it if you `git log --oneline`.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions says `init at version` and i believe the `v` is not actually part of the version but makes it clear that the following text is a version.
