From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zfs=5Funstable:_2.2.6_=E2=86=92_2.3.0-rc2?=
Date: Sat, 19 Oct 2024 13:43:22 +0000
Message-ID: <348703.c2423869578@nixpkgs.nixlore.dev>
In-Reply-To: <348703@nixpkgs.nixlore.dev>
References: <348703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348703#issuecomment-2423869578
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should I know if or if it shouldn’t? What would I do if it failed?
The only reason I am touching it is that `--replace` is deprecated & not
building—& the maintainer hasn’t yet accounted for this change. It seems
unreasonable to make contributors take on the burden of the maintainer
in a separate file from the proposed upgrade. IMO this is what
`--replace-warn` is for.
