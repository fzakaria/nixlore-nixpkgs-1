From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Fix_failing_Skopeo_dockerTools.pullImage_when_/?= =?utf-8?q?run/containers_is_not_=E2=80=A6?=
Date: Fri, 18 Oct 2024 10:57:39 +0000
Message-ID: <294849.c2422196627@nixpkgs.nixlore.dev>
In-Reply-To: <294849@nixpkgs.nixlore.dev>
References: <294849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294849#issuecomment-2422196627
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don't know if it solves the issue, I don't know how I can test this in the context of github actions. What I do know is that this is till a problem and the workaround described [here](https://discourse.nixos.org/t/building-docker-image-in-github-actions-leads-to-skopeo-related-issues/40636/4) is still needed under some circumstances.
