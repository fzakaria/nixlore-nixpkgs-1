From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Tue, 01 Oct 2024 00:54:28 +0000
Message-ID: <345248.c2384571231@nixpkgs.nixlore.dev>
In-Reply-To: <345248@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#issuecomment-2384571231
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec @uncenter `CoreService` is not added. But it still fails for you. I don't know why. I'm not sure why if fails when fetching source.

All I know is it fails in the sandbox and works without one. And this applies to every Rust package I've tried in nixpkgs (that supply hashes for the git-based dependencies).
