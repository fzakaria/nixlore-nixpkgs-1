From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Fix_failing_Skopeo_dockerTools.pullImage_when_/?= =?utf-8?q?run/containers_is_not_=E2=80=A6?=
Date: Tue, 16 Jul 2024 08:33:48 +0000
Message-ID: <294849.c2230329098@nixpkgs.nixlore.dev>
In-Reply-To: <294849@nixpkgs.nixlore.dev>
References: <294849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294849#issuecomment-2230329098
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-sun-will-rise-tomorrow as far as I remember Skopeo is using some go library that will fallback to /run if there is no variable set.

The variable is used indeed for a lot of things, which is irrelevant for this context since nix builds don't access this variable and also because it's only set for the Skopeo pull and nothing else.
