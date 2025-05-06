From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: 6.12.0.182 -> 6.14.1
Date: Tue, 06 May 2025 21:14:04 +0000
Message-ID: <401409.r2796188556@nixpkgs.nixlore.dev>
In-Reply-To: <401409@nixpkgs.nixlore.dev>
References: <401409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401409#pullrequestreview-2796188556
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failures in `godot3-mono` and `snapdragon-profiler` are caused by them not yet supporting the updated mono version.

The wine project is the new owner of the project, so changing the upstream should be fine.

I could not test the darwin changes, but they look fine.

Reviewed-by: zebreus <zebreus@users.noreply.github.com>
