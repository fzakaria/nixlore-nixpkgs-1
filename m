From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: 0.30.1 -> 0.31.0
Date: Mon, 12 May 2025 14:42:28 +0000
Message-ID: <406139.r2833501829@nixpkgs.nixlore.dev>
In-Reply-To: <406139@nixpkgs.nixlore.dev>
References: <406139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406139#pullrequestreview-2833501829
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The maven dependencies are a bit flaky. But since they have not been changed with this version bump and hydra builds on x86_64-linux and it builds for me locally on aarch64-darwin, this should be fine.

Reviewed-by: tricktron <tricktron@users.noreply.github.com>
