From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_less:_`-R`_is_meant_to_be_set_by_default_but_it_isn?= =?utf-8?q?=E2=80=99t?=
Date: Thu, 28 Nov 2024 11:14:17 +0000
Message-ID: <354377.c2505868781@nixpkgs.nixlore.dev>
In-Reply-To: <354377@nixpkgs.nixlore.dev>
References: <354377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354377#issuecomment-2505868781
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my system flake (on MacOS using Home Manager) today and Git no longer uses `less`. No colors, no scrollable output, just dumps the entire thing. I have no idea which commit in the various PRs and commits that are mentioned, caused this, but the fix mentioned by @azuwis does not help in my case.
