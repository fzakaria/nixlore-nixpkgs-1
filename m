From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_bettercap:_2.32.0_=E2=86=92_2.41.0?=
Date: Fri, 28 Feb 2025 23:46:31 +0000
Message-ID: <385937.r2651963793@nixpkgs.nixlore.dev>
In-Reply-To: <385937@nixpkgs.nixlore.dev>
References: <385937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385937#pullrequestreview-2651963793
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, diff looks good and builds fine on x86_64-linux.

however, it would be better to stick to the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

the commit and PR title should be formatted like `pname: previous_version -> update_version`, in this case `bettercap: 2.32.0 -> 2.41.0`
