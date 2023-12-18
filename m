From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Mon, 18 Dec 2023 19:54:50 +0000
Message-ID: <262152.c1861474729@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1861474729
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FollieHiyuki I have added a test for https://github.com/NixOS/nixpkgs/issues/265040 to prevent regressions. At least the binary we produce will not have the issue, while the origin is still unknown.

@malt3 "Backported" remote build fixes from bazel_6, and removed the corresponding patch. Would you mind testing it for remote execution. I never encountered that issue with remote execution myself.
