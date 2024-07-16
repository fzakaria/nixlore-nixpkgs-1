From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Fix_failing_Skopeo_dockerTools.pullImage_when_/?= =?utf-8?q?run/containers_is_not_=E2=80=A6?=
Date: Tue, 16 Jul 2024 08:00:18 +0000
Message-ID: <294849.c2230266577@nixpkgs.nixlore.dev>
In-Reply-To: <294849@nixpkgs.nixlore.dev>
References: <294849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294849#issuecomment-2230266577
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the issue that `XDG_RUNTIME_DIR` points to a non-accessible directory in GitHub Actions, or that it's unset and Skopeo is defaulting to `/run`?

`XDG_RUNTIME_DIR` is used for a lot of things; is there a more fine grained way to tell Skopeo where to put temporary files?
