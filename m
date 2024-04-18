From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 18 Apr 2024 13:18:38 +0000
Message-ID: <303286.c2063850733@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2063850733
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No blockers for CUDA specifically, but there is a related PR open where a decision needs to be made about the recently introduced `virtualisation.containers.cdi` before the release: https://github.com/NixOS/nixpkgs/pull/290979 (CC @ereslibre).

EDIT: Cf. a tracking issue for all things CDI that are worth addressing before the release, https://github.com/NixOS/nixpkgs/issues/290609
