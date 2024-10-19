From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zfs=5Funstable:_2.2.6_=E2=86=92_2.3.0-rc2?=
Date: Sat, 19 Oct 2024 10:04:49 +0000
Message-ID: <348703.c2423736802@nixpkgs.nixlore.dev>
In-Reply-To: <348703@nixpkgs.nixlore.dev>
References: <348703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348703#issuecomment-2423736802
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@surfaceflinger there could also be a broken check for `ifLUKS` as it seems that is the issue? …kinda weird choosing LUKS tho over the FS encryptions.
