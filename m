From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: init-deps.gradle should be dropped on favor of `--write-verification-metadata`
Date: Tue, 18 Feb 2025 11:06:08 +0000
Message-ID: <381969.c2665316730@nixpkgs.nixlore.dev>
In-Reply-To: <381969@nixpkgs.nixlore.dev>
References: <381969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381969#issuecomment-2665316730
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm prototyping with this and it looks like `--dry-run` does not download all dependencies. However I stumbled across [this forum post](https://discuss.gradle.org/t/force-resolving-and-downloading-all-dependencies/35942/5) that suggests to run with `--write-verification-metadata`. I'm trying to drop `init-deps.gradle` in favor of that.
