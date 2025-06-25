From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-?= =?utf-8?q?2025-06-24?=
Date: Wed, 25 Jun 2025 07:05:50 +0000
Message-ID: <419142.c3003617117@nixpkgs.nixlore.dev>
In-Reply-To: <419142@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142#issuecomment-3003617117
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Iirc this is true by default? Correct me if I'm wrong

It's not enabled in `mkDerivation` but many builders like `buildPythonModule` and the like enable it by default
