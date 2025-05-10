From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: fix `checkPhase` with `sandbox=relaxed` on Darwin
Date: Sat, 10 May 2025 20:25:19 +0000
Message-ID: <386891.c2869141659@nixpkgs.nixlore.dev>
In-Reply-To: <386891@nixpkgs.nixlore.dev>
References: <386891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386891#issuecomment-2869141659
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC Hydra builds with the sandbox disabled for Darwin, so this PR shouldn't affect it.
