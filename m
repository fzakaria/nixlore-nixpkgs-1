From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] esphome: 2023.11.6 -> 2023.12.5
Date: Fri, 29 Dec 2023 11:22:49 +0000
Message-ID: <277437.c1871966919@nixpkgs.nixlore.dev>
In-Reply-To: <277437@nixpkgs.nixlore.dev>
References: <277437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277437#issuecomment-1871966919
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for backporting: do we also want to backport [6000c3c](https://github.com/NixOS/nixpkgs/commit/6000c3c94cc92c1570f52fe61406a295fc11ef39) as well ?

Yes. Please redo the picks with `git cherry-pick -x`, so we get references to the picked commits.
