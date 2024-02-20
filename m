From: "ScatteredRay" <ScatteredRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Tue, 20 Feb 2024 00:35:32 +0000
Message-ID: <287846.c1953315414@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-1953315414
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some actual benefit to building that with rocm-llvm?

I don't know specifically. I think some project need it to link against the hip code correctly.

And then from there, there were some problem with conflicting libraries from linking with separate stdenvs with separate libraries. So I think in general it is a bit easier to link with stdenvs that have fewer differences.
