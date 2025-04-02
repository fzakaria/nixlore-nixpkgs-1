From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_gst=5Fall=5F1:_1.24.10_=E2=86=92_1.26.0?=
Date: Wed, 02 Apr 2025 17:40:12 +0000
Message-ID: <390268.c2773276292@nixpkgs.nixlore.dev>
In-Reply-To: <390268@nixpkgs.nixlore.dev>
References: <390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390268#issuecomment-2773276292
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gstreamer.freedesktop.org/releases/1.26/
the release notes have some mentions about cuda things and nvcodec. It might however make sense to put that stuff behind the nixpkgs cuda flag and not build with it by default. That'd alleviate the headache of having the patch be potentially breaking for all systems and reduce the risk to only cuda users.
