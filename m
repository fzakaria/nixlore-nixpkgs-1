From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Fix_failing_Skopeo_dockerTools.pullImage_when_/?= =?utf-8?q?run/containers_is_not_=E2=80=A6?=
Date: Fri, 18 Oct 2024 09:38:25 +0000
Message-ID: <294849.r2377569183@nixpkgs.nixlore.dev>
In-Reply-To: <294849@nixpkgs.nixlore.dev>
References: <294849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294849#pullrequestreview-2377569183
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Are you sure this solves the problem?
I don't see any use of `streamNixShellImage`/`buildNixShellImage` in the [example](https://github.com/dbarrosop/docker-build-gha-issue/blob/9d5bfad0d2e1d56f6b6935fc33d63a763b575147/flake.nix) linked on the discourse thread.

Ping @infinisil, author of `streamNixShellImage`
