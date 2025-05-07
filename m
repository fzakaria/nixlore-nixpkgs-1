From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: servo: fails to launch on aarch64-linux
Date: Wed, 07 May 2025 14:00:12 +0000
Message-ID: <403813.c2858718268@nixpkgs.nixlore.dev>
In-Reply-To: <403813@nixpkgs.nixlore.dev>
References: <403813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403813#issuecomment-2858718268
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theoparis, I've noticed that the passthru checks are giving errors related to the new flag on aarch64, are you able to compile/run servo from the PR? You should just be able to run `nixpkgs-review pr 404597`.
