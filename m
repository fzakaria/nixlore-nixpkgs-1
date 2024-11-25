From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix install names on Darwin
Date: Mon, 25 Nov 2024 15:50:31 +0000
Message-ID: <358079.c2498389505@nixpkgs.nixlore.dev>
In-Reply-To: <358079@nixpkgs.nixlore.dev>
References: <358079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358079#issuecomment-2498389505
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the purpose of `staging` is to batch up mass‐rebuild changes to merge into `staging-next`, where we build everything and triage regressions, and then merge into `master`. (And also `master` merges back into `staging-next` merges back into `staging`, to keep them from drifting! The diagram in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging may make this more or less confusing.)
