From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Mon, 15 Sep 2025 19:06:47 +0000
Message-ID: <400941.c3293539632@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#issuecomment-3293539632
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought ofborg builds are required so was waiting for them to pass on macos, but looking at https://github.com/NixOS/nixpkgs/issues/424273 and that all `(required)` checks are green :heavy_check_mark:  in github UI maybe that's not a blocker (macos builds also work on my machines, but don't know if anyone else tried them, running https://github.com/Mic92/nixpkgs-review independently won't hurt)

Otherwise PR is now updated to latest 8.4.1 and I'm not aware of any merge blockers.
