From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_u-config_0.33.1_=E2=86=92_0.33.3?=
Date: Sun, 06 Apr 2025 20:07:04 +0000
Message-ID: <396636.c2781626884@nixpkgs.nixlore.dev>
In-Reply-To: <396636@nixpkgs.nixlore.dev>
References: <396636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396636#issuecomment-2781626884
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think it should be too difficult to merge these two PRs. If that is alright with @marcin-serwin, I could cherry‐pick and / or manually merge their changes into #357648, but the other way around would also be fine with me.

I have successfully built parts of nixpkgs with `u-config` instead of `pkg-config`, but it requires using the master branch instead of the latest release.
