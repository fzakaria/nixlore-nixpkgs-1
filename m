From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Sat, 12 Oct 2024 21:06:52 +0000
Message-ID: <348045.r2364509186@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#pullrequestreview-2364509186
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Wow, yikes, sorry I didn't catch this in review. Looks like it happened in https://github.com/NixOS/nixpkgs/pull/283813#discussion_r1598754956 and none of us caught it since we don't build on macOS.

Do you happen to know why the build is failing on [OfBorg](https://github.com/NixOS/nixpkgs/pull/348045/checks?check_run_id=31445620682)? No worries if not.

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
